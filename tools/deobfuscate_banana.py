#!/usr/bin/env python3
"""Offline static deobfuscator and extractor for banana/bf_main.lua (Luraph v14+ / Blox Fruits).

Performs strictly offline extraction and cleanup of all statically recoverable layers:
  1. Layer 1 (`DUlv9Xc47` custom register VM + 5-to-4 lookup/LCG stream decoder):
     Extracts the two inner Base85 payloads (`RiPAlyf27` and `h6zPcl6`).
  2. Layer 2 (Luraph custom Base85 substitution `H` + LZMA range coder `U`):
     Decompresses Stage-2 Luau VM loader (`K_vm`, 505,492 bytes) and binary stream (`r_bc`, 1,451,961 bytes).
  3. Layer 3 (`K_vm` tokenizer, AST/block formatter & function extractor):
     Splits the 407 `K_vm` entries into:
       - 95 VM primitives (`string.*`, `bit32.*`, `buffer.*`, `Vector3.new`, ...)
       - 132 lifted Banana Cat Hub Blox Fruits Luau gameplay/utility functions -> `bf_main.functions.lua`
       - 9 curried VM runtime helpers (RC4, chunk decoder, LCG mixer, ...)
       - 164 bytecode/constant deserializers (`IQ`, `DQ`, `sQ`, `nQ`, ...)
       - 7 virtualized Luraph bytecode VM executors -> formatted alongside helpers in `bf_main.k_vm.lua`
  4. Layer 4 (`r_bc` constant pool extraction, optional if local Lua 5.2 binary is available):
     Executes *only* the sandboxed VM deserializer (`IQ`/`DQ`/`nQ`, with all OS/IO/debug/load globals
     removed and all 7 VM bytecode interpreters stubbed out) to recover unencrypted strings, numbers,
     booleans, Vector2/Vector3 constants, and sub-proto descriptors -> `bf_main.constants.txt`.
"""

from __future__ import annotations

import argparse
import hashlib
import math
import os
import re
import struct
import subprocess
from collections import Counter
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List, Optional, Tuple


Token = Tuple[str, str]  # (kind, text) where kind in {"WORD", "NUM", "STR", "SYM"}

MULTI_SYMS = (
    "...", "..=", "//=", "+=", "-=", "*=", "/=", "%=", "^=",
    "==", "~=", "<=", ">=", "..", "//", "::",
)

TWO_CHAR_WORD_PAIRS = {("WORD", "WORD"), ("WORD", "NUM"), ("NUM", "WORD"), ("WORD", "STR"), ("STR", "WORD")}

EXPR_PREV_SYMS = {
    "=", "+=", "-=", "*=", "/=", "//=", "%=", "^=", "..=",
    "(", "[", "{", ",", "+", "-", "*", "/", "//", "%", "^", "#", "..",
    "==", "~=", "<", "<=", ">", ">=",
}
EXPR_PREV_WORDS = {"return", "and", "or", "not", "elseif", "if", "while", "until"}

VM_EXECUTOR_KEYS = {"[10655]", "[13097]", "[12325]", "[12894]", "[9036]", "[9330]", "[7488]"}
VM_CURRIED_KEYS = {"[1245]", "[5273]", "[15000]", "[9206]", "[10803]", "[12068]", "[9098]", "[14103]", "[14177]"}


# ---------------------------------------------------------------------------
# Layer 1: DUlv9Xc47 outer VM + 5-to-4 lookup/LCG stream decoder
# ---------------------------------------------------------------------------

def _extract_du_call_args(src: str) -> List[str]:
    """Extract the 3 literal arguments passed to the outer DUlv9Xc47 VM closure."""
    idx_call = src.find("end)({")
    if idx_call < 0:
        raise ValueError("Could not locate DUlv9Xc47 VM call site `end)({`")
    i = idx_call + 5  # points at first `{`
    depth = 0
    args: List[str] = []
    arg_start = i
    n = len(src)
    while i < n:
        if src[i : i + 2] == "[[":
            end_s = src.find("]]", i + 2)
            if end_s < 0:
                raise ValueError("Unterminated long bracket string in DUlv9Xc47 call")
            i = end_s + 2
            continue
        c = src[i]
        if c in ('"', "'"):
            q = c
            i += 1
            while i < n and src[i] != q:
                if src[i] == "\\":
                    i += 1
                i += 1
            i += 1
            continue
        if c in "({":
            depth += 1
        elif c in ")}":
            if depth == 0:
                args.append(src[arg_start:i])
                break
            depth -= 1
        elif c == "," and depth == 0:
            args.append(src[arg_start:i])
            arg_start = i + 1
        i += 1
    if len(args) != 3:
        raise ValueError(f"Expected 3 arguments to DUlv9Xc47 VM, got {len(args)}")
    return args


def _du_5to4_decode(k_str: str, g_tbl: Dict[int, int], seed: int, words_out: int) -> bytes:
    """5-to-4 Base85-like table sum + LCG XOR stream decoder used inside DUlv9Xc47."""
    buf = bytearray(words_out * 4)
    wx = 0
    raw_b = k_str.encode("latin1")
    for j in range(0, words_out * 4, 4):
        b0, b1, b2, b3, b4 = raw_b[wx], raw_b[wx + 1], raw_b[wx + 2], raw_b[wx + 3], raw_b[wx + 4]
        seed = (seed * 1664525 + 1013904223) % 4294967296
        val = (g_tbl[b0] + g_tbl[b1 + 256] + g_tbl[b2 + 512] + g_tbl[b3 + 768] + g_tbl[b4 + 1024]) ^ seed
        struct.pack_into("<I", buf, j, val & 0xFFFFFFFF)
        wx += 5
    return bytes(buf)


class _Vector3Sim(dict):
    def __init__(self, x: float, y: float, z: float) -> None:
        super().__init__(X=x, Y=y, Z=z, Magnitude=math.sqrt(x * x + y * y + z * z))
        self.X, self.Y, self.Z = x, y, z
        self["Dot"] = lambda me, o: me.X * o.X + me.Y * o.Y + me.Z * o.Z

    def __add__(self, o: "_Vector3Sim") -> "_Vector3Sim":
        return _Vector3Sim(self.X + o.X, self.Y + o.Y, self.Z + o.Z)


class _UDim2Sim(dict):
    def __init__(self, xs: float, xo: float, ys: float, yo: float) -> None:
        super().__init__(X={"Scale": xs, "Offset": xo}, Y={"Scale": ys, "Offset": yo})


class _InstSim(dict):
    pass


def _lua_typeof(v: object) -> str:
    if isinstance(v, _Vector3Sim):
        return "Vector3"
    if isinstance(v, _UDim2Sim):
        return "UDim2"
    if isinstance(v, _InstSim):
        return "Instance"
    if isinstance(v, dict):
        return "table"
    if isinstance(v, str):
        return "string"
    return type(v).__name__


def extract_layer1_payloads(src: str) -> Tuple[bytes, bytes]:
    """Execute the outer DUlv9Xc47 VM statically to extract RiPAlyf27 and h6zPcl6."""
    args = _extract_du_call_args(src)

    # Extract initial LCG params and encrypted header length directly from DUlv9Xc47 body
    m_hdr = re.search(
        r"for\s+\w+=1,(\d+)\s+do\s+\w+=\w+\*(\d+)%(\d+)",
        src[:2200],
    )
    m_init = re.search(r"local\s+\w+,\w+,\w+=\{[^}]+\},1,(\d+)", src[:2200])
    if not m_hdr or not m_init:
        raise ValueError("Could not parse DUlv9Xc47 header LCG parameters")
    hdr_words = int(m_hdr.group(1))
    lcg_mul = int(m_hdr.group(2))
    lcg_mod = int(m_hdr.group(3))
    p2 = int(m_init.group(1))

    mk: List[int] = [0] + [int(x) for x in args[0].strip("{}").split(",")]
    for j in range(1, hdr_words + 1):
        p2 = (p2 * lcg_mul) % lcg_mod
        mk[j] = (mk[j] - p2) % lcg_mod

    payload = args[2][2:-2]
    if payload.startswith("\n"):
        payload = payload[1:]

    def tbl_create(n: int, v: object = None) -> Dict[int, object]:
        return {idx: v for idx in range(1, n + 1)} if v is not None else {}

    mo = {
        1: _lua_typeof,
        2: {"new": _UDim2Sim},
        3: {"new": _Vector3Sim},
        4: None,
        5: {"concat": lambda t: "".join(t[idx] for idx in range(1, len(t) + 1)), "create": tbl_create},
        6: _InstSim(),
        7: _du_5to4_decode,
        8: {
            "byte": lambda s, p=1: ord(s[p - 1]) if isinstance(s, str) else s[p - 1],
            "len": len,
            "sub": lambda s, a, b=None: s[a - 1 : b],
        },
    }
    bq: Dict[int, object] = {1: mo, 2: payload}
    pc = 1
    out_buf: Optional[bytes] = None
    while True:
        op, a, b, c = mk[pc], mk[pc + 1], mk[pc + 2], mk[pc + 3]
        pc += 4
        if op == 775275:
            bq[a] = bq[b][bq[c]]  # type: ignore[index]
        elif op == 295283:
            bq[a] = bq.get(b)
        elif op == 541010:
            k = int(bq[a])  # type: ignore[arg-type]
            s = 0
            for idx in range(pc, len(mk)):
                k = (k * lcg_mul) % lcg_mod
                v = (mk[idx] - k) % lcg_mod
                mk[idx] = v
                s = (s + v) % lcg_mod
            bq[a] = k
            if s != b:
                raise RuntimeError(f"DUlv9Xc47 integrity sum mismatch: {s} != {b}")
        elif op == 812149:
            bq[a] = int(bq[b] % bq[c])  # type: ignore[operator]
        elif op == 37396:
            if bq.get(a) == bq.get(b):
                pc = c
        elif op == 170867:
            fn = bq[a]
            fn_args = [bq.get(a + j) for j in range(1, b + 1)]
            res = fn(*fn_args)  # type: ignore[operator]
            if isinstance(res, tuple):
                bq[a], bq[a + 1] = res[0], res[1]
            else:
                bq[a], bq[a + 1] = res, None
        elif op == 534294:
            bq[a] = bq[b] + bq[c]  # type: ignore[operator]
        elif op == 685061:
            bq[a] = bq[b] * bq[c]  # type: ignore[operator]
        elif op == 283287:
            if bq.get(a) < bq.get(b):  # type: ignore[operator]
                pc = c
        elif op == 967642:
            out_buf = bq[a]  # type: ignore[assignment]
            break
        elif op == 836143:
            bq[a] = {}
        elif op == 1931:
            bq[a][bq[b]] = bq.get(c)  # type: ignore[index]
        elif op == 865318:
            bq[a] = b
        elif op == 436695:
            pc = a
        elif op == 577037:
            bq[a] = "".join(chr(mk[b + j]) for j in range(1, c + 1))
        elif op == 325937:
            bq[a] = bq[b] - bq[c]  # type: ignore[operator]
        else:
            raise RuntimeError(f"Unknown DUlv9Xc47 opcode: {op}")

    if not isinstance(out_buf, (bytes, bytearray)):
        raise RuntimeError("DUlv9Xc47 VM did not produce a byte buffer")

    m_ripa = re.search(r"local\s+RiPAlyf27=buffer\.readstring\(\w+,(\d+),(\d+)\)", src)
    m_h6z = re.search(r"local\s+h6zPcl6=buffer\.readstring\(\w+,(\d+),(\d+)\)", src)
    if not m_ripa or not m_h6z:
        raise ValueError("Could not parse RiPAlyf27 / h6zPcl6 slice offsets")
    r_off, r_len = int(m_ripa.group(1)), int(m_ripa.group(2))
    h_off, h_len = int(m_h6z.group(1)), int(m_h6z.group(2))
    return bytes(out_buf[r_off : r_off + r_len]), bytes(out_buf[h_off : h_off + h_len])


# ---------------------------------------------------------------------------
# Layer 2: Luraph custom Base85 + LZMA range coder (`U`)
# ---------------------------------------------------------------------------

def parse_stage2_params(src: str) -> Tuple[str, Dict[str, str], int, int]:
    """Parse Stage-2 Base85 substitution table `H`, pattern `w`, and LZMA output lengths."""
    tail = src[-8000:]
    m_w = re.search(r'w="([^"]+)"', tail)
    m_h_start = re.search(r",H=\{", tail)
    # Match `p(g,y,<k_len>),p(g,Z,<r_len>)`
    m_lens = re.search(r"p\(g,\w+,(\d+)\),p\(g,\w+,(\d+)\)", tail)
    if not m_w or not m_h_start or not m_lens:
        raise ValueError("Could not parse Stage-2 H / w / LZMA length parameters")

    # Scan balanced `{...}` for H while respecting quoted string literals
    idx = m_h_start.end()
    depth = 1
    while idx < len(tail) and depth > 0:
        ch = tail[idx]
        if ch in ('"', "'"):
            q = ch
            idx += 1
            while idx < len(tail) and tail[idx] != q:
                if tail[idx] == "\\":
                    idx += 1
                idx += 1
        elif ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                break
        idx += 1
    h_raw = tail[m_h_start.end() : idx]

    pattern = m_w.group(1)
    h_map: Dict[str, str] = {}
    for m in re.finditer(r'\["((?:\\.|[^"\\])+)"\]="((?:\\.|[^"\\])+)"', h_raw):
        k = bytes(m.group(1), "utf-8").decode("unicode_escape")
        v = bytes(m.group(2), "utf-8").decode("unicode_escape")
        h_map[k] = v

    if not h_map:
        raise ValueError("Parsed empty H substitution map")
    return pattern, h_map, int(m_lens.group(1)), int(m_lens.group(2))


def decode_b85_luraph(raw_bytes: bytes, h_map: Dict[str, str], pattern: str = r"[ -&|-~]") -> bytes:
    """Decode Luraph Stage-2 custom Base85 payload with H multi-char macro expansion."""
    # First 4 bytes are skipped by `r(buf, 5)` in the Lua loader
    text = raw_bytes[4:].decode("latin1")
    text = re.sub(pattern, lambda m: h_map[m.group(0)], text)
    b = text.encode("latin1")
    out_len = len(b)
    buf = bytearray(b)
    write_pos = 0
    for z in range(0, out_len, 5):
        b0, b1, b2, b3, b4 = buf[z], buf[z + 1], buf[z + 2], buf[z + 3], buf[z + 4]
        val = (
            (b0 - 39) * 85
            + (b1 - 39) * 7225
            + (b2 - 39)
            + (b3 - 39) * 52200625
            + (b4 - 39) * 614125
        )
        struct.pack_into("<I", buf, write_pos, val & 0xFFFFFFFF)
        write_pos += 4
    return bytes(buf[:write_pos])


def lzma_decompress(src: bytes, out_len: int) -> bytes:
    """Pure Python implementation of Luraph's LZMA range coder (`U`)."""
    O, K, r, i, I, F, Y, N, p, P, k, C, t, c = 4, 6, 64, 4, 14, 4, 16, 3, 3, 8, 8, 8, 256, 2
    z_div, D_top, s_init = 32, 2048, 1024

    code = (((((src[0] * 256 + src[1]) * 256 + src[2]) * 256) + src[3]) * 256) + src[4]
    pos = 5
    rng = 4294967295
    src_len = len(src)

    def read_byte(p_idx: int) -> int:
        return src[p_idx] if p_idx < src_len else 0

    def norm() -> None:
        nonlocal rng, code, pos
        if rng <= 16777215:
            rng *= 256
            pos += 1
            code = code * 256 + read_byte(pos - 1)

    def read_direct(bits: int) -> int:
        nonlocal rng, code
        u = 0
        for _ in range(bits):
            rng //= 2
            u *= 2
            if code >= rng:
                code -= rng
                u += 1
            norm()
        return u

    def dec_bit(probs: List[int], idx: int) -> int:
        nonlocal rng, code
        a = probs[idx]
        bound = (rng // D_top) * a
        if code < bound:
            rng = bound
            probs[idx] = a + (D_top - a) // z_div
            bit = 0
        else:
            rng -= bound
            code -= bound
            probs[idx] = a - a // z_div
            bit = 1
        norm()
        return bit

    def dec_tree(probs: List[int], num_bits: int, limit: int) -> int:
        z = 1
        for _ in range(num_bits):
            z = z * 2 + dec_bit(probs, z)
        return z - limit

    pow2 = [1 << x for x in range(33)]

    def dec_rev(probs: List[int], base: int, num_bits: int) -> int:
        u = 1
        w = 0
        for b_idx in range(num_bits):
            bit = dec_bit(probs, base + u)
            u = u * 2 + bit
            w += bit * pow2[b_idx]
        return w

    def dec_lit_matched(probs: List[int], match_byte: int) -> int:
        u = 1
        for w_idx in range(7, -1, -1):
            a = (match_byte // pow2[w_idx]) % 2
            bit = dec_bit(probs, u + a * 256 + 256)
            u = u * 2 + bit
            if a != bit:
                while u < 256:
                    u = u * 2 + dec_bit(probs, u)
                break
        return u % 256

    z_out = bytearray(out_len)
    state_next = [0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 4, 5]
    a_lit = [[s_init] * 768 for _ in range(8)]
    u_is_match = [s_init] * 12
    b_is_rep = [s_init] * 12
    s_is_rep0 = [s_init] * 12
    r_is_rep1 = [s_init] * 12
    m_is_rep2 = [s_init] * 12
    e_is_rep0long = [s_init] * 12
    e_dist_slot = [[s_init] * 64 for _ in range(4)]
    j_pos_encoders = [s_init] * 115
    x_align = [s_init] * 16

    d_len = [0, s_init, s_init, [s_init] * 8, [s_init] * 8, [s_init] * 256]
    x_len = [0, s_init, s_init, [s_init] * 8, [s_init] * 8, [s_init] * 256]

    m, g_r1, v_r2, f_r3 = 0, 0, 0, 0
    h_prev: Optional[int] = 0
    n = 0
    st = 0

    while n < out_len:
        if dec_bit(u_is_match, st) == 0:
            u_b = h_prev if h_prev is not None else (0 if n == 0 else z_out[n - 1])
            q_tbl = a_lit[u_b >> 5]
            if st < 7:
                s_val = dec_tree(q_tbl, 8, 256)
            else:
                g_pos = n - m
                mb = 0 if g_pos == 0 else z_out[g_pos - 1]
                s_val = dec_lit_matched(q_tbl, mb)
            z_out[n] = s_val
            h_prev = s_val
            n += 1
            st = state_next[st]
        else:
            g_len: Optional[int] = None
            if dec_bit(b_is_rep, st) != 0:
                if dec_bit(s_is_rep0, st) == 0:
                    if dec_bit(e_is_rep0long, st) == 0:
                        g_len = 1
                        st = 9 if st < 7 else 11
                else:
                    if dec_bit(r_is_rep1, st) == 0:
                        w_dist = g_r1
                    else:
                        if dec_bit(m_is_rep2, st) == 0:
                            w_dist = v_r2
                        else:
                            w_dist, f_r3 = f_r3, v_r2
                        v_r2 = g_r1
                    m, g_r1 = w_dist, m
                if g_len is None:
                    st = 8 if st < 7 else 11
                    if dec_bit(x_len, 1) == 0:  # type: ignore[arg-type]
                        w_off = dec_tree(x_len[3], N, k)  # type: ignore[arg-type]
                    elif dec_bit(x_len, 2) == 0:  # type: ignore[arg-type]
                        w_off = k + dec_tree(x_len[4], p, C)  # type: ignore[arg-type]
                    else:
                        w_off = 16 + dec_tree(x_len[5], P, t)  # type: ignore[arg-type]
                    g_len = c + w_off
            else:
                if dec_bit(d_len, 1) == 0:  # type: ignore[arg-type]
                    w_off = dec_tree(d_len[3], N, k)  # type: ignore[arg-type]
                elif dec_bit(d_len, 2) == 0:  # type: ignore[arg-type]
                    w_off = k + dec_tree(d_len[4], p, C)  # type: ignore[arg-type]
                else:
                    w_off = 16 + dec_tree(d_len[5], P, t)  # type: ignore[arg-type]
                g_len = c + w_off
                w_diff = g_len - c
                dist_slot = dec_tree(e_dist_slot[3 if O <= w_diff else w_diff], K, r)
                if dist_slot >= i:
                    bits_w = (dist_slot // 2) - 1
                    orig = dist_slot
                    dist_val = (2 + dist_slot % 2) * pow2[bits_w]
                    if orig < I:
                        dist_val += dec_rev(j_pos_encoders, dist_val - orig, bits_w)
                    else:
                        dist_val += read_direct(bits_w - F) * Y + dec_rev(x_align, 0, F)
                else:
                    dist_val = dist_slot
                st = 7 if st < 7 else 10
                if dist_val >= n:
                    break
                m, g_r1, v_r2, f_r3 = dist_val, m, g_r1, v_r2

            if g_len <= m + 1:
                src_pos = n - m - 1
                z_out[n : n + g_len] = z_out[src_pos : src_pos + g_len]
                h_prev = None
                n += g_len
            else:
                for _ in range(g_len):
                    val = z_out[n - m - 1]
                    z_out[n] = val
                    h_prev = val
                    n += 1
    return bytes(z_out)


# ---------------------------------------------------------------------------
# Layer 3: K_vm tokenizer, parser, classification, and Luau pretty-printer
# ---------------------------------------------------------------------------

def tokenize_lua(s: str, start: int, end: int) -> List[Token]:
    """Tokenize Lua/Luau source slice `s[start:end]` accurately."""
    toks: List[Token] = []
    i = start
    while i < end:
        c = s[i]
        if c in " \t\n\r":
            i += 1
            continue
        if s[i : i + 2] == "--":
            if s[i : i + 4] == "--[[":
                j = s.find("]]", i + 4, end)
                i = end if j < 0 else j + 2
            else:
                j = s.find("\n", i + 2, end)
                i = end if j < 0 else j + 1
            continue
        if c in ('"', "'"):
            j = i + 1
            while j < end and s[j] != c:
                if s[j] == "\\":
                    j += 2
                else:
                    j += 1
            toks.append(("STR", s[i : j + 1]))
            i = j + 1
            continue
        if c == "[" and i + 1 < end and s[i + 1] in ("[", "="):
            eqs = 0
            k = i + 1
            while k < end and s[k] == "=":
                eqs += 1
                k += 1
            if k < end and s[k] == "[":
                close_pat = "]" + ("=" * eqs) + "]"
                j = s.find(close_pat, k + 1, end)
                if j < 0:
                    raise ValueError(f"Unclosed long string at {i}")
                toks.append(("STR", s[i : j + len(close_pat)]))
                i = j + len(close_pat)
                continue
        if c.isdigit() or (c == "." and i + 1 < end and s[i + 1].isdigit()):
            j = i
            if s[j : j + 2] in ("0x", "0X", "0b", "0B"):
                j += 2
                while j < end and (s[j].isalnum() or s[j] == "_"):
                    j += 1
            else:
                while j < end and (s[j].isdigit() or s[j] in "._"):
                    j += 1
                if j < end and s[j] in ("e", "E"):
                    j += 1
                    if j < end and s[j] in ("+", "-"):
                        j += 1
                    while j < end and (s[j].isdigit() or s[j] == "_"):
                        j += 1
            toks.append(("NUM", s[i:j]))
            i = j
            continue
        if c.isalpha() or c == "_":
            j = i + 1
            while j < end and (s[j].isalnum() or s[j] == "_"):
                j += 1
            toks.append(("WORD", s[i:j]))
            i = j
            continue
        matched = False
        for ms in MULTI_SYMS:
            if s[i : i + len(ms)] == ms:
                toks.append(("SYM", ms))
                i += len(ms)
                matched = True
                break
        if matched:
            continue
        toks.append(("SYM", c))
        i += 1
    return toks


EXPR_CONT_SYMS = {
    ".", ":", "[", "(", "{", "+", "-", "*", "/", "//", "%", "^",
    "..", "==", "~=", "<", "<=", ">", ">=", "=", "+=", "-=", "*=", "/=", "//=", "%=", "^=", "..=",
}
EXPR_NON_END_WORDS = {"return", "and", "or", "not", "elseif", "if", "while", "until", "then", "else", "do", "in", "local", "function"}


def _close_completed_if_exprs(
    stack: List[List[str]], tk: str, tv: str, prev_tok: Optional[Token] = None
) -> None:
    """Close active Luau `if ... then ... else ...` expressions upon enclosing delimiter or statement start."""
    if tk == "SYM" and tv in (";", ",", ")", "]", "}"):
        while stack and stack[-1] == ["IF_EXPR", "ELSE"]:
            stack.pop()
        return
    if tk == "WORD":
        if tv in ("then", "do", "else", "elseif"):
            while stack and stack[-1] == ["IF_EXPR", "ELSE"]:
                stack.pop()
            return
        if tv in ("end", "until"):
            while stack and stack[-1][0] == "IF_EXPR":
                stack.pop()
            return

    # Close completed `IF_EXPR` if previous token already completed a primary expression
    # and the current token cannot legally continue an infix/postfix expression (e.g. next statement `if ...`, `local ...`).
    if prev_tok is not None and stack and stack[-1] == ["IF_EXPR", "ELSE"]:
        pk, pv = prev_tok
        prev_complete = (
            pk in ("NUM", "STR")
            or (pk == "SYM" and pv in (")", "]", "}"))
            or (pk == "WORD" and (pv in ("true", "false", "nil") or pv not in EXPR_NON_END_WORDS))
        )
        cur_continues = (
            (tk == "SYM" and tv in EXPR_CONT_SYMS)
            or (tk == "WORD" and tv in ("and", "or"))
        )
        if prev_complete and not cur_continues:
            while stack and stack[-1] == ["IF_EXPR", "ELSE"]:
                stack.pop()


def _is_if_expression(stack: List[List[str]], prev_tok: Optional[Token]) -> bool:
    """Distinguish a Luau ternary `if` expression from a Lua statement `if`."""
    if prev_tok is not None:
        pk, pv = prev_tok
        if (pk == "SYM" and pv in EXPR_PREV_SYMS) or (pk == "WORD" and pv in EXPR_PREV_WORDS):
            return True
    return bool(stack and stack[-1][0] == "IF_EXPR" and stack[-1][1] in ("COND", "THEN", "ELSE"))


def _step_luau_stack(stack: List[List[str]], tk: str, tv: str, prev_tok: Optional[Token]) -> str:
    """Advance Luau block/bracket stack by one token; return semantic event tag."""
    _close_completed_if_exprs(stack, tk, tv, prev_tok)
    if tk == "SYM":
        if tv in ("(", "[", "{"):
            if tv == "(" and stack and stack[-1] == ["FUNC", "WAIT_PAREN"]:
                stack[-1][1] = "PARAMS"
                return "FUNC_PAREN_OPEN"
            stack.append([tv, ""])
            return f"OPEN_{tv}"
        if tv == ")":
            if stack and stack[-1] == ["FUNC", "PARAMS"]:
                stack[-1][1] = "BODY"
                return "FUNC_PAREN_CLOSE"
            top = stack.pop()
            if top[0] != "(":
                raise AssertionError(f"Mismatched ')' against {top}")
            return "CLOSE_)"
        if tv in ("]", "}"):
            top = stack.pop()
            expected = "[" if tv == "]" else "{"
            if top[0] != expected:
                raise AssertionError(f"Mismatched '{tv}' against {top}")
            return f"CLOSE_{tv}"
        return "SYM"
    if tk == "WORD":
        if tv == "function":
            stack.append(["FUNC", "WAIT_PAREN"])
            return "FUNC_OPEN"
        if tv == "do":
            stack.append(["DO", "BODY"])
            return "DO_OPEN"
        if tv == "repeat":
            stack.append(["REPEAT", "BODY"])
            return "REPEAT_OPEN"
        if tv == "until":
            top = stack.pop()
            if top[0] != "REPEAT":
                raise AssertionError(f"Mismatched 'until' against {top}")
            return "UNTIL_CLOSE"
        if tv == "end":
            top = stack.pop()
            if top[0] not in ("FUNC", "DO", "IF_STMT"):
                raise AssertionError(f"Mismatched 'end' against {top}")
            return "END_CLOSE"
        if tv == "if":
            kind = "IF_EXPR" if _is_if_expression(stack, prev_tok) else "IF_STMT"
            stack.append([kind, "COND"])
            return kind
        if tv == "then":
            if not stack or stack[-1][0] not in ("IF_STMT", "IF_EXPR"):
                raise AssertionError(f"'then' without active if: {stack[-3:]}")
            stack[-1][1] = "THEN"
            return "STMT_THEN" if stack[-1][0] == "IF_STMT" else "EXPR_THEN"
        if tv in ("elseif", "else"):
            if not stack or stack[-1][0] not in ("IF_STMT", "IF_EXPR"):
                raise AssertionError(f"'{tv}' without active if: {stack[-3:]}")
            is_stmt = stack[-1][0] == "IF_STMT"
            stack[-1][1] = "COND" if tv == "elseif" else "ELSE"
            return f"{'STMT' if is_stmt else 'EXPR'}_{tv.upper()}"
    return "TOK"


def parse_kvm_entries(kvm_src: str) -> Tuple[List[Tuple[str, List[Token]]], str]:
    """Parse `return setmetatable({ ... }, {}):IQ(...)` into ordered (key, tokens) pairs."""
    prefix = "return setmetatable({"
    start_pos = kvm_src.find(prefix)
    if start_pos < 0:
        raise ValueError("Unexpected K_vm header")
    start_idx = start_pos + len(prefix)
    end_idx = kvm_src.rfind("},{}")
    if end_idx < 0:
        end_idx = kvm_src.rfind("}, {}")
    if end_idx < 0:
        raise ValueError("Unexpected K_vm trailer")

    toks = tokenize_lua(kvm_src, start_idx, end_idx)
    entries: List[Tuple[str, List[Token]]] = []
    i = 0
    n = len(toks)
    while i < n:
        if toks[i] == ("SYM", "["):
            j = i + 1
            while toks[j] != ("SYM", "]"):
                j += 1
            key = "[" + "".join(t[1] for t in toks[i + 1 : j]) + "]"
            assert toks[j + 1] == ("SYM", "=")
            val_start = j + 2
        elif toks[i][0] == "WORD" and i + 1 < n and toks[i + 1] == ("SYM", "="):
            key = toks[i][1]
            val_start = i + 2
        else:
            raise ValueError(f"Unexpected entry syntax at token {i}: {toks[i : i + 6]}")

        stack: List[List[str]] = []
        k = val_start
        while k < n:
            tk, tv = toks[k]
            prev = toks[k - 1] if k > val_start else None
            _close_completed_if_exprs(stack, tk, tv, prev)
            if not stack and tk == "SYM" and tv in (",", ";"):
                break
            _step_luau_stack(stack, tk, tv, prev)
            k += 1

        if stack:
            raise ValueError(f"Unclosed entry {key}: {stack}")
        entries.append((key, toks[val_start:k]))
        i = k + 1
    return entries, kvm_src[end_idx:]


def is_curried_entry(vt: List[Token]) -> bool:
    """Return True if entry follows Luraph lifted closure shape `function(...) return function(...)`."""
    return (
        len(vt) > 10
        and vt[0] == ("WORD", "function")
        and any(vt[idx : idx + 2] == [("WORD", "return"), ("WORD", "function")] for idx in range(min(15, len(vt))))
    )


def decode_lua_str_utf8(raw_tok: str) -> str:
    """Decode numeric UTF-8 escape sequences inside a Lua string literal while preserving valid syntax."""
    if not (raw_tok.startswith('"') or raw_tok.startswith("'")):
        return raw_tok
    q = raw_tok[0]
    inner = raw_tok[1:-1]
    out_bytes = bytearray()
    i = 0
    n = len(inner)
    while i < n:
        if inner[i] == "\\" and i + 1 < n:
            nxt = inner[i + 1]
            if nxt.isdigit():
                j = i + 1
                while j < n and j < i + 4 and inner[j].isdigit():
                    j += 1
                out_bytes.append(int(inner[i + 1 : j]) & 0xFF)
                i = j
                continue
            elif nxt == "n":
                out_bytes.append(10)
                i += 2
                continue
            elif nxt == "r":
                out_bytes.append(13)
                i += 2
                continue
            elif nxt == "t":
                out_bytes.append(9)
                i += 2
                continue
            elif nxt == "\\":
                out_bytes.append(92)
                i += 2
                continue
            elif nxt == '"':
                out_bytes.append(34)
                i += 2
                continue
            elif nxt == "'":
                out_bytes.append(39)
                i += 2
                continue
            elif nxt == "a":
                out_bytes.append(7)
                i += 2
                continue
            elif nxt == "b":
                out_bytes.append(8)
                i += 2
                continue
            elif nxt == "f":
                out_bytes.append(12)
                i += 2
                continue
            elif nxt == "v":
                out_bytes.append(11)
                i += 2
                continue
            elif nxt == "x" and i + 3 < n:
                out_bytes.append(int(inner[i + 2 : i + 4], 16))
                i += 4
                continue
            elif nxt == "z":
                i += 2
                while i < n and inner[i] in " \t\r\n":
                    i += 1
                continue
            elif nxt == "\n":
                out_bytes.append(10)
                i += 2
                continue
        out_bytes.extend(inner[i].encode("utf-8"))
        i += 1

    try:
        text = bytes(out_bytes).decode("utf-8")
    except UnicodeDecodeError:
        return raw_tok

    res = [q]
    for ch in text:
        o = ord(ch)
        if ch == "\\":
            res.append("\\\\")
        elif ch == q:
            res.append("\\" + q)
        elif ch == "\n":
            res.append("\\n")
        elif ch == "\r":
            res.append("\\r")
        elif ch == "\t":
            res.append("\\t")
        elif o < 32 or o == 127:
            res.append(f"\\{o}")
        else:
            res.append(ch)
    res.append(q)
    return "".join(res)


def rewrite_vm_pack_calls(vt: List[Token]) -> List[Token]:
    """Replace unshadowed VM pack/unpack calls (`_[127]` -> `table.pack`, `_:_h(x)` -> `table.unpack(x, 1, x.n)`)."""
    idx2 = next(
        (i for i in range(2, min(18, len(vt) - 1)) if vt[i : i + 2] == [("WORD", "return"), ("WORD", "function")]),
        None,
    )
    if idx2 is None:
        return vt
    p2e = idx2 + 3
    while vt[p2e] != ("SYM", ")"):
        p2e += 1
    p2_words = {tv for tk, tv in vt[idx2 + 3 : p2e] if tk == "WORD"}
    if "_" in p2_words:
        return vt

    out: List[Token] = []
    stack: List[List[str]] = []
    # Track lexical block depths (len(block_stack)) where `_` is locally shadowed
    block_stack: List[str] = []
    shadow_depths: List[int] = []

    def cur_depth() -> int:
        return len(block_stack)

    def is_shadowed() -> bool:
        return bool(shadow_depths)

    i = 0
    n = len(vt)
    while i < n:
        tk, tv = vt[i]
        raw_prev = vt[i - 1] if i > 0 else None
        ev = _step_luau_stack(stack, tk, tv, raw_prev)

        # Pop shadow depths when leaving block
        if ev in ("END_CLOSE", "UNTIL_CLOSE"):
            d_leaving = cur_depth()
            if block_stack:
                block_stack.pop()
            while shadow_depths and shadow_depths[-1] >= d_leaving:
                shadow_depths.pop()
        elif ev in ("STMT_ELSEIF", "STMT_ELSE"):
            d_leaving = cur_depth()
            while shadow_depths and shadow_depths[-1] >= d_leaving:
                shadow_depths.pop()
        elif ev in ("FUNC_OPEN", "DO_OPEN", "STMT_THEN", "REPEAT_OPEN"):
            block_stack.append(ev)

        if i <= p2e:
            out.append((tk, tv))
            i += 1
            continue

        # Detect `_` shadowing declarations inside current block
        if tk == "WORD" and tv == "local":
            # Inspect variable name list before `=`, `;`, `function`, etc.
            j = i + 1
            while j < n and vt[j][0] == "WORD":
                if vt[j][1] == "_":
                    shadow_depths.append(cur_depth())
                    break
                j += 1
                if j < n and vt[j] == ("SYM", ","):
                    j += 1
                else:
                    break
        elif tk == "WORD" and tv == "for":
            j = i + 1
            while j < n and vt[j][0] == "WORD" and vt[j][1] not in ("in", "do"):
                if vt[j][1] == "_":
                    # Active starting inside loop block (`cur_depth() + 1` once `do` opens)
                    shadow_depths.append(cur_depth() + 1)
                    break
                j += 1
                if j < n and vt[j] == ("SYM", ","):
                    j += 1
                else:
                    break
        elif ev == "FUNC_PAREN_OPEN":
            j = i + 1
            while j < n and vt[j] != ("SYM", ")"):
                if vt[j] == ("WORD", "_"):
                    shadow_depths.append(cur_depth())
                    break
                j += 1

        if not is_shadowed():
            if i + 3 < n and vt[i : i + 4] == [("WORD", "_"), ("SYM", "["), ("NUM", "127"), ("SYM", "]")]:
                # Keep stack accurate across skipped tokens (`[` and `]`)
                _step_luau_stack(stack, "SYM", "[", ("WORD", "_"))
                _step_luau_stack(stack, "NUM", "127", ("SYM", "["))
                _step_luau_stack(stack, "SYM", "]", ("NUM", "127"))
                out.extend([("WORD", "table"), ("SYM", "."), ("WORD", "pack")])
                i += 4
                continue
            if (
                i + 5 < n
                and vt[i : i + 4] == [("WORD", "_"), ("SYM", ":"), ("WORD", "_h"), ("SYM", "(")]
                and vt[i + 4][0] == "WORD"
                and vt[i + 5] == ("SYM", ")")
            ):
                arg_tok = vt[i + 4]
                _step_luau_stack(stack, "SYM", ":", ("WORD", "_"))
                _step_luau_stack(stack, "WORD", "_h", ("SYM", ":"))
                _step_luau_stack(stack, "SYM", "(", ("WORD", "_h"))
                _step_luau_stack(stack, arg_tok[0], arg_tok[1], ("SYM", "("))
                _step_luau_stack(stack, "SYM", ")", arg_tok)
                out.extend(
                    [
                        ("WORD", "table"),
                        ("SYM", "."),
                        ("WORD", "unpack"),
                        ("SYM", "("),
                        arg_tok,
                        ("SYM", ","),
                        ("NUM", "1"),
                        ("SYM", ","),
                        arg_tok,
                        ("SYM", "."),
                        ("WORD", "n"),
                        ("SYM", ")"),
                    ]
                )
                i += 6
                continue

        out.append((tk, tv))
        i += 1
    return out


def format_luau_tokens(vt: List[Token], base_indent: int = 1, decode_utf8: bool = True) -> str:
    """Format a Luau token list with clean 4-space indentation, tracking Luau if-expressions."""
    lines: List[str] = []
    cur: List[str] = []
    indent = base_indent
    stack: List[List[str]] = []
    prev_tok: Optional[Token] = None
    paren_depth = 0
    brace_depth = 0
    last_minus_binary = False

    def flush(add_empty: bool = False) -> None:
        nonlocal cur, last_minus_binary
        text = "".join(cur).strip()
        if text or add_empty:
            lines.append(("    " * indent + text) if text else "")
        cur = []
        last_minus_binary = False

    def _is_binary_minus_prev(p: Optional[Token]) -> bool:
        if p is None:
            return False
        pk, pv = p
        if pk in ("NUM", "STR"):
            return True
        if pk == "WORD":
            return pv not in ("return", "and", "or", "not", "if", "elseif", "then", "else", "while", "until", "do")
        return pk == "SYM" and pv in (")", "]")

    def need_space(p: Optional[Token], t: Token) -> bool:
        if p is None or not cur:
            return False
        pk, pv = p
        tk, tv = t
        if (pk, tk) in TWO_CHAR_WORD_PAIRS or (pk == "NUM" and tk == "NUM"):
            return True
        if pk == "SYM" and pv in (",", ";"):
            return True
        if (pk == "SYM" and pv in ("=", "+=", "-=", "*=", "/=", "//=", "%=", "^=", "..=", "==", "~=", "<=", ">=", "<", ">", "..")) or (
            tk == "SYM" and tv in ("=", "+=", "-=", "*=", "/=", "//=", "%=", "^=", "..=", "==", "~=", "<=", ">=", "<", ">", "..")
        ):
            return True
        if pk == "SYM" and pv in ("+", "*", "/", "//", "%", "^") and tk in ("WORD", "NUM", "STR", "SYM"):
            return True
        if tk == "SYM" and tv in ("+", "*", "/", "//", "%", "^"):
            return True
        if pk == "SYM" and pv == "-":
            return last_minus_binary
        if tk == "SYM" and tv == "-" and _is_binary_minus_prev(p):
            return True
        if pk == "WORD" and tk == "SYM" and tv == "(":
            return pv in ("and", "or", "not", "if", "elseif", "while", "until", "return")
        if pk == "WORD" and tk == "SYM" and tv in ("{", "-", "+"):
            return True
        if pk == "SYM" and pv in (")", "]", "}") and tk == "WORD":
            return True
        if pk == "SYM" and pv in (":", ".") and tk == "WORD":
            return False
        return False

    def emit(t: Token) -> None:
        nonlocal prev_tok, last_minus_binary
        tk, tv = t
        if decode_utf8 and tk == "STR":
            tv = decode_lua_str_utf8(tv)
        tok = (tk, tv)
        if need_space(prev_tok, tok):
            cur.append(" ")
        last_minus_binary = (tk == "SYM" and tv == "-" and _is_binary_minus_prev(prev_tok))
        cur.append(tv)
        prev_tok = tok

    n = len(vt)
    for idx, (tk, tv) in enumerate(vt):
        raw_prev = vt[idx - 1] if idx > 0 else None
        ev = _step_luau_stack(stack, tk, tv, raw_prev)

        if ev == "END_CLOSE":
            if cur:
                flush()
            indent = max(base_indent, indent - 1)
            emit((tk, tv))
            nxt = vt[idx + 1] if idx + 1 < n else None
            if nxt is None or not (nxt[0] == "SYM" and nxt[1] in (")", ",", ";", ".", ":")):
                flush()
                prev_tok = None
        elif ev == "UNTIL_CLOSE":
            if cur:
                flush()
            indent = max(base_indent, indent - 1)
            emit((tk, tv))
        elif ev == "STMT_ELSEIF":
            if cur:
                flush()
            indent = max(base_indent, indent - 1)
            emit((tk, tv))
        elif ev == "STMT_ELSE":
            if cur:
                flush()
            indent = max(base_indent, indent - 1)
            emit((tk, tv))
            flush()
            prev_tok = None
            indent += 1
        elif ev == "STMT_THEN":
            emit((tk, tv))
            flush()
            prev_tok = None
            indent += 1
        elif ev == "DO_OPEN":
            emit((tk, tv))
            flush()
            prev_tok = None
            indent += 1
        elif ev == "REPEAT_OPEN":
            emit((tk, tv))
            flush()
            prev_tok = None
            indent += 1
        elif ev == "FUNC_PAREN_CLOSE":
            emit((tk, tv))
            flush()
            prev_tok = None
            indent += 1
        elif ev == "OPEN_(":
            paren_depth += 1
            emit((tk, tv))
        elif ev == "CLOSE_)":
            paren_depth = max(0, paren_depth - 1)
            emit((tk, tv))
        elif ev == "OPEN_{":
            brace_depth += 1
            emit((tk, tv))
        elif ev == "CLOSE_}":
            brace_depth = max(0, brace_depth - 1)
            emit((tk, tv))
        elif tk == "SYM" and tv == ";":
            if cur:
                flush()
            prev_tok = None
        elif tk == "SYM" and tv == "," and brace_depth > 0 and paren_depth == 0 and len("".join(cur)) > 80:
            emit((tk, tv))
            flush()
            prev_tok = None
        else:
            emit((tk, tv))

    if cur:
        flush()
    if stack:
        raise AssertionError(f"Unclosed AST stack after formatting: {stack}")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
# Feature/Metadata Summarizer for the 132 Banana Cat Hub Luau functions
# ---------------------------------------------------------------------------

def summarize_gameplay_func(key: str, vt: List[Token]) -> Dict[str, object]:
    """Extract concise structural metadata (strings, Remotes, Settings keys, Globals) for a function."""
    strs: List[str] = []
    settings_keys: List[str] = []
    remotes: List[str] = []
    custom_funcs: List[str] = []

    ignore_words = {
        "local", "function", "return", "elseif", "then", "else", "true", "false", "nil",
        "while", "repeat", "until", "pairs", "ipairs", "next", "math", "string", "table",
        "game", "task", "wait", "delay", "spawn", "pcall", "xpcall", "tonumber", "tostring",
        "type", "typeof", "unpack", "pack", "error", "assert", "select", "Vector3", "Vector2",
        "CFrame", "Color3", "UDim2", "UDim", "Instance", "Enum", "Settings", "getgenv",
        "LocalPlayer", "Players", "Workspace", "workspace", "ReplicatedStorage", "Remotes",
        "CommF_", "Character", "HumanoidRootPart", "Humanoid", "PlayerGui", "Backpack",
        "FindFirstChild", "WaitForChild", "GetChildren", "GetDescendants", "IsA",
        "DistanceFromCharacter", "Position", "Magnitude", "Health", "MaxHealth", "Value",
        "Enabled", "Visible", "Parent", "Destroy", "Clone", "Name", "CFrame", "LookVector",
        "continue", "break", "for", "in", "do", "end", "if", "and", "or", "not", "m", "u",
        "B", "y", "J", "O", "F", "t", "V", "a", "P", "T", "G", "d", "L", "E", "Q", "s",
        "n", "S", "b", "v", "p", "X", "D", "R", "w", "U", "h", "q", "Z", "M", "g", "_",
    }

    n = len(vt)
    for i, (tk, tv) in enumerate(vt):
        if tk == "STR":
            dec = decode_lua_str_utf8(tv)
            if len(dec) >= 2 and dec[0] in ('"', "'"):
                val = dec[1:-1]
                if val and val not in strs:
                    strs.append(val)
                if i >= 2 and vt[i - 2] == ("WORD", "Settings") and vt[i - 1] == ("SYM", "["):
                    if val not in settings_keys:
                        settings_keys.append(val)
                if i >= 4 and vt[i - 4 : i - 1] == [("WORD", "InvokeServer"), ("SYM", "(")] or (
                    i >= 2 and vt[i - 2 : i] == [("WORD", "InvokeServer"), ("SYM", "(")]
                ):
                    if val not in remotes:
                        remotes.append(val)
        elif tk == "WORD" and tv not in ignore_words and len(tv) > 2:
            if i + 1 < n and vt[i + 1] == ("SYM", "(") and (i == 0 or vt[i - 1][1] not in (".", ":")):
                if tv not in custom_funcs:
                    custom_funcs.append(tv)

    # Infer human-readable tag from content
    joined = " ".join(strs + settings_keys + remotes + custom_funcs).lower()
    tag = "General Helper"
    for kw, label in (
        ("upgrade", "Weapon Upgrade"),
        ("prehistoric", "Prehistoric Island / Dragon Event"),
        ("draco", "Draco Race / Dojo"),
        ("dojo", "Dojo Trainer Quest"),
        ("cdk", "Cursed Dual Katana (CDK)"),
        ("tushita", "Tushita / CDK"),
        ("soulguitar", "Soul Guitar Puzzle"),
        ("cyborg", "Cyborg / Law Raid"),
        ("ghoul", "Ghoul / Race"),
        ("getbluegear", "Mirage Island / Blue Gear"),
        ("mirage", "Mirage Island / Full Moon"),
        ("mysticisland", "Mirage Island / Gear"),
        ("enemyspawns", "Quest / Mob Spawns Init"),
        ("kitsune", "Kitsune Island / Azure Ember"),
        ("azure ember", "Kitsune Island / Azure Ember"),
        ("leviathan", "Leviathan / Sea Event"),
        ("sea event", "Sea Event / Boat"),
        ("speedboat", "Boat / Sea Navigation"),
        ("trial", "Race V4 Trial"),
        ("raceenergy", "Race V3/V4 Awakening"),
        ("checkrace", "Race Check / V3"),
        ("esp", "ESP / Visuals"),
        ("bring mob", "Mob Bring / Farm"),
        ("stackfarm", "Auto Farm / Stack"),
        ("bartilo", "Bartilo Quest"),
        ("hornedman", "Horned Man / Rainbow Haki"),
        ("citizenquest", "Citizen Quest / Musketeer Hat"),
        ("dark dagger", "Dark Dagger / rip_indra"),
        ("fishing", "Fishing Event"),
        ("berry", "Berry Collector"),
        ("chest", "Chest Collector"),
        ("schema", "Remote Config / Schema API"),
        ("webhook", "Webhook / Notification"),
        ("teleport", "Teleport / Travel"),
        ("realm", "Sea Realm Teleport"),
        ("combat", "Combat / Attack"),
        ("cooldown", "Skill Cooldown"),
        ("hop", "Server Hop"),
        ("option", "UI / Config Loader"),
    ):
        if kw in joined:
            tag = label
            break

    return {
        "key": key,
        "tok_count": len(vt),
        "tag": tag,
        "settings": settings_keys[:6],
        "remotes": remotes[:6],
        "calls": custom_funcs[:6],
        "strs": [s for s in strs if s not in ("Workspace", "ReplicatedStorage", "Players")][:5],
    }


def write_outputs(
    bf_path: Path,
    out_dir: Path,
    lua_bin: Optional[Path],
    dump_raw: bool = False,
) -> Dict[str, object]:
    """Run all offline extraction layers on `bf_main.lua` and write clean deliverables."""
    src = bf_path.read_text(encoding="utf-8")
    ripa, h6z = extract_layer1_payloads(src)
    pattern, h_map, k_len, r_len = parse_stage2_params(src)

    y_buf = decode_b85_luraph(h6z, h_map, pattern)
    z_buf = decode_b85_luraph(ripa, h_map, pattern)
    k_vm_bytes = lzma_decompress(y_buf, k_len)
    r_bc_bytes = lzma_decompress(z_buf, r_len)
    k_vm_src = k_vm_bytes.decode("utf-8")

    out_dir.mkdir(parents=True, exist_ok=True)
    if dump_raw:
        (out_dir / "bf_main.K_vm.raw.lua").write_bytes(k_vm_bytes)
        (out_dir / "bf_main.r_bc.raw.bin").write_bytes(r_bc_bytes)

    entries, _tail = parse_kvm_entries(k_vm_src)

    gameplay: List[Tuple[str, List[Token]]] = []
    vm_curried: List[Tuple[str, List[Token]]] = []
    vm_execs: List[Tuple[str, List[Token]]] = []
    deser_helpers: List[Tuple[str, List[Token]]] = []
    primitives: List[Tuple[str, List[Token]]] = []

    for key, vt in entries:
        if key in VM_EXECUTOR_KEYS:
            vm_execs.append((key, vt))
        elif key in VM_CURRIED_KEYS:
            vm_curried.append((key, vt))
        elif is_curried_entry(vt):
            gameplay.append((key, vt))
        elif len(vt) > 10 and vt[0] == ("WORD", "function"):
            deser_helpers.append((key, vt))
        else:
            primitives.append((key, vt))

    # --- 1. Write banana/bf_main.functions.lua (132 Banana Cat Hub Luau functions) ---
    metas = [summarize_gameplay_func(k, vt) for k, vt in gameplay]
    func_lines: List[str] = [
        "--[[",
        f"  Banana Cat Hub (Blox Fruits) — Extracted De-Lifted Luau Functions",
        f"  Source        : {bf_path.name} ({len(src):,} bytes, SHA256={hashlib.sha256(src.encode('utf-8')).hexdigest()[:16]}...)",
        f"  Stage-2 K_vm  : {len(k_vm_bytes):,} bytes (SHA256={hashlib.sha256(k_vm_bytes).hexdigest()[:16]}...), {len(entries)} entries",
        f"  Extracted     : {len(gameplay)} Blox Fruits Luau functions (curried closure factories lifted by Luraph)",
        "  Notes         :",
        "    * Valid Luau syntax preserved (`+=`, `if ... then ... else ...` expressions, `continue`).",
        "    * Decimal UTF-8 string escapes (Vietnamese/English UI labels) decoded cleanly.",
        "    * Unshadowed `_[127]` / `_:_h(t)` resolved to `table.pack` / `table.unpack(t, 1, t.n)`.",
        "    * Remaining `m[6][m[5]]` / `u[6][u[5]]` expressions read/write Luraph VM upvalue cells.",
        "",
        "  INDEX OF EXTRACTED FUNCTIONS:",
    ]
    for idx, meta in enumerate(metas, 1):
        extra_bits = []
        if meta["settings"]:
            extra_bits.append("Settings=" + ", ".join(repr(x) for x in meta["settings"]))  # type: ignore[arg-type]
        if meta["remotes"]:
            extra_bits.append("Remotes=" + ", ".join(repr(x) for x in meta["remotes"]))  # type: ignore[arg-type]
        if not extra_bits and meta["calls"]:
            extra_bits.append("Calls=" + ", ".join(meta["calls"][:4]))  # type: ignore[index]
        info_s = (" | " + "; ".join(extra_bits)) if extra_bits else ""
        func_lines.append(f"    {idx:3d}. {str(meta['key']):8s} [{meta['tok_count']:4d} toks] {meta['tag']}{info_s}")
    func_lines.extend(["--]]", "", "return {"])

    for idx, ((key, vt), meta) in enumerate(zip(gameplay, metas), 1):
        clean_vt = rewrite_vm_pack_calls(vt)
        body = format_luau_tokens(clean_vt, base_indent=1, decode_utf8=True)
        # Attach `[key] = ` cleanly to the first line's indentation
        assert body.startswith("    ")
        body = f"    {key} = " + body[4:]
        hdr_parts = [f"-- [{idx}/{len(gameplay)}] {key} | {meta['tag']} | {meta['tok_count']} tokens"]
        if meta["settings"]:
            hdr_parts.append("--   Settings: " + ", ".join(repr(x) for x in meta["settings"]))  # type: ignore[arg-type]
        if meta["remotes"]:
            hdr_parts.append("--   Remotes : " + ", ".join(repr(x) for x in meta["remotes"]))  # type: ignore[arg-type]
        if meta["strs"]:
            hdr_parts.append("--   Strings : " + ", ".join(repr(x[:40]) for x in meta["strs"]))  # type: ignore[arg-type]
        func_lines.extend(hdr_parts)
        func_lines.append(body + ("," if idx < len(gameplay) else ""))
        func_lines.append("")

    func_lines.append("}")
    funcs_out = out_dir / "bf_main.functions.lua"
    funcs_out.write_text("\n".join(func_lines) + "\n", encoding="utf-8")

    # --- 2. Write banana/bf_main.k_vm.lua (Stage-2 Loader, Primitives, VM Helpers & VMs) ---
    kvm_lines: List[str] = [
        "--[[",
        "  Banana Cat Hub — Stage-2 Luraph Loader & VM Architecture (`K_vm`)",
        f"  Raw K_vm Size : {len(k_vm_bytes):,} bytes | Binary Stream r_bc: {len(r_bc_bytes):,} bytes",
        f"  Entries (407) : {len(primitives)} primitives | {len(gameplay)} gameplay funcs (-> bf_main.functions.lua)",
        f"                  {len(vm_curried)} curried VM helpers | {len(deser_helpers)} deserializers | {len(vm_execs)} VM executors",
        "--]]",
        "",
        "local VM = setmetatable({",
        "    -- === 1. PRIMITIVES & TABLES ===",
    ]
    for key, vt in primitives:
        val_str = format_luau_tokens(vt, base_indent=1, decode_utf8=True).lstrip()
        kvm_lines.append(f"    {key} = {val_str},")

    kvm_lines.append("")
    kvm_lines.append("    -- === 2. CURRIED VM RUNTIME HELPERS (RC4 / Chunk Decoder / LCG / Upval Helpers) ===")
    for key, vt in vm_curried:
        body = format_luau_tokens(vt, base_indent=1, decode_utf8=False)
        kvm_lines.append(f"    {key} = {body[4:]},")

    kvm_lines.append("")
    kvm_lines.append("    -- === 3. DESERIALIZER / BYTECODE STREAM HELPERS (164 functions) ===")
    for key, vt in deser_helpers:
        body = format_luau_tokens(vt, base_indent=1, decode_utf8=False)
        kvm_lines.append(f"    {key} = {body[4:]},")

    kvm_lines.append("")
    kvm_lines.append("    -- === 4. VIRTUALIZED LURAPH VM EXECUTORS (7 interpreters) ===")
    for key, vt in vm_execs:
        kvm_lines.append(f"    -- Executor {key} ({len(vt)} tokens)")
        body = format_luau_tokens(vt, base_indent=1, decode_utf8=False)
        kvm_lines.append(f"    {key} = {body[4:]},")

    kvm_lines.extend(["}, {})", "", "return VM"])
    kvm_out = out_dir / "bf_main.k_vm.lua"
    kvm_out.write_text("\n".join(kvm_lines) + "\n", encoding="utf-8")

    # --- 3. Stage 4: Constant Pool & Metadata Dump via Offline Sandboxed Lua 5.2 ---
    const_out = out_dir / "bf_main.constants.txt"
    const_stats: Dict[str, object] = {}
    if lua_bin and lua_bin.exists():
        const_report, const_stats = extract_constants_sandboxed(
            bf_path=bf_path,
            ripa=ripa,
            h6z=h6z,
            k_vm_bytes=k_vm_bytes,
            r_bc_bytes=r_bc_bytes,
            primitives=primitives,
            deser_helpers=deser_helpers,
            vm_execs=vm_execs,
            vm_curried=vm_curried,
            gameplay=gameplay,
            lua_bin=lua_bin,
        )
        const_out.write_text(const_report, encoding="utf-8")

    return {
        "ripa_sha": hashlib.sha256(ripa).hexdigest()[:16],
        "h6z_sha": hashlib.sha256(h6z).hexdigest()[:16],
        "k_vm_len": len(k_vm_bytes),
        "k_vm_sha": hashlib.sha256(k_vm_bytes).hexdigest()[:16],
        "r_bc_len": len(r_bc_bytes),
        "r_bc_sha": hashlib.sha256(r_bc_bytes).hexdigest()[:16],
        "entries_total": len(entries),
        "primitives": len(primitives),
        "gameplay": len(gameplay),
        "vm_curried": len(vm_curried),
        "deser_helpers": len(deser_helpers),
        "vm_execs": len(vm_execs),
        "const_stats": const_stats,
        "funcs_file": str(funcs_out),
        "kvm_file": str(kvm_out),
        "consts_file": str(const_out),
    }


def _shannon_entropy(data: bytes) -> float:
    if not data:
        return 0.0
    counts = Counter(data)
    n = len(data)
    return -sum((c / n) * math.log2(c / n) for c in counts.values())


def extract_constants_sandboxed(
    *,
    bf_path: Path,
    ripa: bytes,
    h6z: bytes,
    k_vm_bytes: bytes,
    r_bc_bytes: bytes,
    primitives: List[Tuple[str, List[Token]]],
    deser_helpers: List[Tuple[str, List[Token]]],
    vm_execs: List[Tuple[str, List[Token]]],
    vm_curried: List[Tuple[str, List[Token]]],
    gameplay: List[Tuple[str, List[Token]]],
    lua_bin: Path,
) -> Tuple[str, Dict[str, object]]:
    """Run ONLY the validated Lua 5.2 deserializer (`IQ`/`DQ`/`nQ`) in a strict sandbox."""
    # Reconstruct sanitized Lua 5.2 table using ONLY primitives + deser_helpers (no VM executors, no curried Lua funcs!)
    def raw_join(vt: List[Token]) -> str:
        out: List[str] = []
        for idx, (tk, tv) in enumerate(vt):
            if idx > 0 and (
                (vt[idx - 1][0] in ("WORD", "NUM") and tk in ("WORD", "NUM"))
                or (vt[idx - 1][0] == "WORD" and tk == "STR")
            ):
                out.append(" ")
            out.append(tv)
        return "".join(out)

    # Inject loop step guards into nQ and sQ to handle out-of-range / encrypted offsets cleanly
    sanitized_entries: List[str] = []
    for k, vt in primitives:
        sanitized_entries.append(f"{k}={raw_join(vt)}")
    for k, vt in deser_helpers:
        code_s = raw_join(vt)
        if k == "nQ":
            code_s = code_s.replace(
                "while J do",
                'local __stp=0; while J do __stp=__stp+1; if __IN_SCAN and __stp>2000 then raw_error("step_limit s="..tostring(s)) end;',
                1,
            )
        elif k == "sQ":
            code_s = code_s.replace(
                "while B do",
                'local __stp2=0; while B do __stp2=__stp2+1; if __IN_SCAN and __stp2>2000 then raw_error("sQ_limit") end;',
                1,
            )
        sanitized_entries.append(f"{k}={code_s}")
    for k, _ in vm_execs:
        sanitized_entries.append(f'{k}=__MAKE_STUB("{k}", "VM")')
    for k, _ in vm_curried + gameplay:
        sanitized_entries.append(f'{k}=__MAKE_STUB("{k}", "LUAU")')

    # Encode r_bc as Lua decimal escape chunks so script runs self-contained via stdin without file I/O
    # Wait: even cleaner and faster — split r_bc into hex pairs and decode in 1 line of Lua!
    hex_rbc = r_bc_bytes[:170000].hex()  # DQ only consumes 159,524 bytes; pad to full length virtually or pass full hex
    full_len = len(r_bc_bytes)

    lua_script = f'''
local raw_pairs, raw_type, raw_pcall, raw_error, raw_string, raw_table, raw_math, raw_bit32 =
  pairs, type, pcall, error, string, table, math, bit32
local orig_srep = string.rep
string.rep = function(st, cnt) if cnt > 2000000 then raw_error("bad srep") end return orig_srep(st, cnt) end
os, io, debug, dofile, loadfile, load, loadstring, require = nil, nil, nil, nil, nil, nil, nil, nil

bit32.countlz = function(n)
  n = n % 4294967296
  if n == 0 then return 32 end
  local c = 0
  while n < 2147483648 do n = n * 2; c = c + 1 end
  return c
end
bit32.countrz = function(n)
  n = n % 4294967296
  if n == 0 then return 32 end
  local c = 0
  while (n % 2) == 0 do n = raw_math.floor(n / 2); c = c + 1 end
  return c
end
table.create = function(n, v)
  if n > 2000000 then raw_error("bad tbl.create n=" .. tostring(n)) end
  local t = {{}}
  if v ~= nil then for i = 1, n do t[i] = v end end
  return t
end
table.move = function(a1, f, e, t, a2)
  a2 = a2 or a1
  if e - f > 2000000 then raw_error("bad tbl.move") end
  if t <= f or a1 ~= a2 then
    for i = 0, e - f do a2[t + i] = a1[f + i] end
  else
    for i = e - f, 0, -1 do a2[t + i] = a1[f + i] end
  end
  return a2
end
table.clear = function(t) for k in raw_pairs(t) do t[k] = nil end end
local function make_rbx(nm) return function(...) return {{ __rbx = nm, ... }} end end
UDim2 = {{ new = make_rbx("UDim2") }}
UDim = {{ new = make_rbx("UDim") }}
Vector3 = {{ new = make_rbx("Vector3") }}
Vector2 = {{ new = make_rbx("Vector2") }}
Color3 = {{ new = make_rbx("Color3") }}
Rect = {{ new = make_rbx("Rect") }}
vector = {{ create = make_rbx("vector") }}
typeof = function(v) return (raw_type(v) == "table" and v.__rbx) or raw_type(v) end
unpack = raw_table.unpack
function getfenv() return _ENV end
function setfenv(f) return f end
coroutine.close = function() return true end

buffer = {{}}
function buffer.create(len)
  if len > 5000000 then raw_error("bad len=" .. tostring(len)) end
  return {{ __buf = true, len = len, data = {{}} }}
end
function buffer.fromstring(s)
  local d = {{}}
  for i = 1, #s do d[i - 1] = raw_string.byte(s, i) end
  return {{ __buf = true, len = #s, data = d }}
end
function buffer.fromhex(h, total_len)
  local d = {{}}
  local idx = 0
  for i = 1, #h, 2 do
    d[idx] = tonumber(h:sub(i, i + 1), 16)
    idx = idx + 1
  end
  return {{ __buf = true, len = total_len, data = d }}
end
function buffer.tostring(b)
  local o, d = {{}}, b.data
  for i = 0, b.len - 1 do o[i + 1] = raw_string.char(d[i] or 0) end
  return raw_table.concat(o)
end
function buffer.len(b) return b.len end
function buffer.fill(b, off, val, count)
  count = count or (b.len - off)
  if count > 2000000 then raw_error("bad fill") end
  val = (val or 0) % 256
  local d = b.data
  for i = 0, count - 1 do d[off + i] = val end
end
function buffer.copy(dst, dstOff, src, srcOff, count)
  srcOff = srcOff or 0
  count = count or (src.len - srcOff)
  if count > 2000000 then raw_error("bad copy") end
  local sd, dd = src.data, dst.data
  if dst == src and dstOff > srcOff then
    for i = count - 1, 0, -1 do dd[dstOff + i] = sd[srcOff + i] or 0 end
  else
    for i = 0, count - 1 do dd[dstOff + i] = sd[srcOff + i] or 0 end
  end
end
function buffer.readu8(b, o) return b.data[o] or 0 end
function buffer.readi8(b, o) local v = b.data[o] or 0 return v >= 128 and v - 256 or v end
function buffer.writeu8(b, o, v) b.data[o] = raw_math.floor(v) % 256 end
function buffer.writei8(b, o, v) b.data[o] = raw_math.floor(v) % 256 end
function buffer.readu16(b, o) local d = b.data return (d[o] or 0) + (d[o + 1] or 0) * 256 end
function buffer.readi16(b, o) local v = buffer.readu16(b, o) return v >= 32768 and v - 65536 or v end
function buffer.writeu16(b, o, v) v = raw_math.floor(v) % 65536 b.data[o] = v % 256 b.data[o + 1] = raw_math.floor(v / 256) % 256 end
function buffer.writei16(b, o, v) buffer.writeu16(b, o, v) end
function buffer.readu32(b, o) local d = b.data return (d[o] or 0) + (d[o + 1] or 0) * 256 + (d[o + 2] or 0) * 65536 + (d[o + 3] or 0) * 16777216 end
function buffer.readi32(b, o) local v = buffer.readu32(b, o) return v >= 2147483648 and v - 4294967296 or v end
function buffer.writeu32(b, o, v)
  v = raw_math.floor(v) % 4294967296
  local d = b.data
  d[o], d[o + 1], d[o + 2], d[o + 3] = v % 256, raw_math.floor(v / 256) % 256, raw_math.floor(v / 65536) % 256, raw_math.floor(v / 16777216) % 256
end
function buffer.writei32(b, o, v) buffer.writeu32(b, o, v) end
function buffer.readstring(b, o, c)
  if c > 2000000 then raw_error("bad readstring") end
  local out, d = {{}}, b.data
  for i = 0, c - 1 do out[i + 1] = raw_string.char(d[o + i] or 0) end
  return raw_table.concat(out)
end
function buffer.writestring(b, o, s, c) c = c or #s for i = 1, c do b.data[o + i - 1] = raw_string.byte(s, i) end end
function buffer.readf32(b, o)
  local u = buffer.readu32(b, o)
  local sign = (u >= 2147483648) and -1 or 1
  u = u % 2147483648
  local exp = raw_math.floor(u / 8388608)
  local mant = u % 8388608
  if exp == 0 then return mant == 0 and sign * 0.0 or sign * raw_math.ldexp(mant / 8388608, -126)
  elseif exp == 255 then return mant == 0 and sign * (1 / 0) or (0 / 0) end
  return sign * raw_math.ldexp(1 + mant / 8388608, exp - 127)
end
function buffer.readf64(b, o)
  local lo, hi = buffer.readu32(b, o), buffer.readu32(b, o + 4)
  local sign = (hi >= 2147483648) and -1 or 1
  hi = hi % 2147483648
  local exp = raw_math.floor(hi / 1048576)
  local mant = (hi % 1048576) * 4294967296 + lo
  if exp == 0 then return mant == 0 and sign * 0.0 or sign * raw_math.ldexp(mant / 4503599627370496, -1022)
  elseif exp == 2047 then return mant == 0 and sign * (1 / 0) or (0 / 0) end
  return sign * raw_math.ldexp(1 + mant / 4503599627370496, exp - 1023)
end

local __IN_SCAN = false
local __CAPTURED = {{}}
local function __MAKE_STUB(id, kind)
  return function(self, ...)
    local args = raw_table.pack(...)
    local idx = #__CAPTURED + 1
    local rec = {{ proto_idx = idx, fn_id = id, kind = kind, args = args }}
    __CAPTURED[idx] = rec
    return setmetatable({{ __proto_rec = rec }}, {{
      __call = function() return {{ __called_stub = rec }} end
    }})
  end
end

local VM = setmetatable({{{",".join(sanitized_entries)}}}, {{}})
local orig_DQ = VM.DQ
local iq_y = nil
local root_F, root_magic = nil, nil
VM.DQ = function(self, y, F, magic)
  if __IN_SCAN and F == root_F then raw_error("skip_root_" .. tostring(F)) end
  if not root_F then root_F, root_magic = F, magic end
  iq_y = y
  return orig_DQ(self, y, F, magic)
end

local rbc_buf = buffer.fromhex("{hex_rbc}", {full_len})
VM:IQ(rbc_buf)
__IN_SCAN = true

local y6 = iq_y[6]
local buf = iq_y[5]
local buf_len = buf.len
local consumed = VM[80]
local ctx = rawget(__CAPTURED[1].args[4], -2)
local snap_y6 = {{}}
for i = 1, #y6 do snap_y6[i] = y6[i] end

local strs, tbls, nums, bools, errs, out_range = {{}}, {{}}, {{}}, {{}}, {{}}, {{}}
for i = 1, #snap_y6 do
  local v = snap_y6[i]
  if v >= 0 and v < buf_len then
    iq_y[6] = snap_y6
    local ok, res = raw_pcall(function() return VM:nQ(v, iq_y, i, ctx) end)
    iq_y[6] = snap_y6
    if ok then
      local tp = raw_type(res)
      if tp == "string" then strs[#strs + 1] = {{i, v, res}}
      elseif tp == "number" then nums[#nums + 1] = {{i, v, res}}
      elseif tp == "boolean" then bools[#bools + 1] = {{i, v, res}}
      elseif tp == "table" then tbls[#tbls + 1] = {{i, v, res}}
      end
    else
      errs[#errs + 1] = {{i, v, tostring(res)}}
    end
  else
    local dec = raw_bit32.bxor(v, 366554901)
    local b0 = (dec >= 0 and dec < buf_len) and buffer.readu8(buf, dec) or -1
    out_range[#out_range + 1] = {{i, v, dec, b0}}
  end
end

local function esc_str(s)
  local o = {{'"'}}
  for i = 1, #s do
    local b = raw_string.byte(s, i)
    if b == 92 then o[#o + 1] = "\\\\\\\\"
    elseif b == 34 then o[#o + 1] = '\\\\"'
    elseif b == 10 then o[#o + 1] = "\\\\n"
    elseif b == 13 then o[#o + 1] = "\\\\r"
    elseif b == 9 then o[#o + 1] = "\\\\t"
    elseif b < 32 or b >= 127 then o[#o + 1] = raw_string.format("\\\\%03d", b)
    else o[#o + 1] = raw_string.char(b)
    end
  end
  o[#o + 1] = '"'
  return raw_table.concat(o)
end

local function fmt_tbl(t, depth)
  if depth > 2 then return "{{...}}" end
  local parts, cnt = {{}}, 0
  for k, v in raw_pairs(t) do
    cnt = cnt + 1
    if cnt <= 16 then
      local ks = raw_type(k) == "string" and esc_str(k) or tostring(k)
      local vs
      if raw_type(v) == "table" and v.__rbx then
        local args = {{}}
        for ai = 1, #v do args[ai] = tostring(v[ai]) end
        vs = v.__rbx .. "(" .. raw_table.concat(args, ", ") .. ")"
      elseif raw_type(v) == "table" then
        vs = fmt_tbl(v, depth + 1)
      elseif raw_type(v) == "string" then
        vs = esc_str(v)
      else
        vs = tostring(v)
      end
      parts[#parts + 1] = ks .. "=" .. vs
    end
  end
  if cnt > 16 then parts[#parts + 1] = "...(" .. cnt .. " total)" end
  return "{{" .. raw_table.concat(parts, ", ") .. "}}"
end

print(raw_string.format("SUMMARY root_F=%s magic=%s consumed=%d total_rbc=%d y5_len=%d y6_total=%d str=%d tbl=%d num=%d bool=%d err=%d out_range=%d",
  tostring(root_F), tostring(root_magic), consumed, buf_len + (consumed - buf_len), buf_len, #snap_y6, #strs, #tbls, #nums, #bools, #errs, #out_range))
print("CONSUMED_EXACT=" .. tostring(consumed))
for _, it in ipairs(strs) do print(raw_string.format("STR\t%d\t%d\t%s", it[1], it[2], esc_str(it[3]))) end
for _, it in ipairs(tbls) do print(raw_string.format("TBL\t%d\t%d\t%s", it[1], it[2], fmt_tbl(it[3], 0))) end
for _, it in ipairs(nums) do print(raw_string.format("NUM\t%d\t%d\t%.17g", it[1], it[2], it[3])) end
for _, it in ipairs(bools) do print(raw_string.format("BOOL\t%d\t%d\t%s", it[1], it[2], tostring(it[3]))) end
for _, it in ipairs(errs) do print(raw_string.format("ERR\t%d\t%d\t%s", it[1], it[2], it[3])) end
for _, it in ipairs(out_range) do print(raw_string.format("XOR\t%d\t%d\t%d\t%d", it[1], it[2], it[3], it[4])) end
'''
    proc = subprocess.run([str(lua_bin), "-"], input=lua_script, capture_output=True, text=True, check=False)
    if proc.returncode != 0:
        raise RuntimeError(f"Sandboxed Lua constant extractor failed ({proc.returncode}):\n{proc.stderr}")
    raw_lines = proc.stdout.splitlines()

    strs, tbls, nums, bools, errs, xors = [], [], [], [], [], []
    summary: Dict[str, object] = {}
    consumed = 0
    for line in raw_lines:
        if line.startswith("SUMMARY "):
            for kv in line[8:].split():
                k, v = kv.split("=", 1)
                summary[k] = int(v) if v.lstrip("-").isdigit() else v
        elif line.startswith("CONSUMED_EXACT="):
            consumed = int(line.split("=", 1)[1])
        elif line.startswith("STR\t"):
            strs.append(line.split("\t", 3)[1:])
        elif line.startswith("TBL\t"):
            tbls.append(line.split("\t", 3)[1:])
        elif line.startswith("NUM\t"):
            nums.append(line.split("\t", 3)[1:])
        elif line.startswith("BOOL\t"):
            bools.append(line.split("\t", 3)[1:])
        elif line.startswith("ERR\t"):
            errs.append(line.split("\t", 3)[1:])
        elif line.startswith("XOR\t"):
            xors.append(line.split("\t", 4)[1:])

    ent_head = _shannon_entropy(r_bc_bytes[:consumed])
    ent_tail = _shannon_entropy(r_bc_bytes[consumed:])
    xor_tags = Counter(int(x[3]) for x in xors)

    rep: List[str] = [
        "=" * 78,
        "BANANA CAT HUB (bf_main.lua) — OFFLINE CONSTANT POOL & VM METADATA",
        "=" * 78,
        f"Input File          : {bf_path.name} ({bf_path.stat().st_size:,} bytes)",
        f"Layer 1 RiPAlyf27   : {len(ripa):,} bytes (SHA256={hashlib.sha256(ripa).hexdigest()[:16]})",
        f"Layer 1 h6zPcl6     : {len(h6z):,} bytes (SHA256={hashlib.sha256(h6z).hexdigest()[:16]})",
        f"Layer 2 K_vm.lua    : {len(k_vm_bytes):,} bytes (SHA256={hashlib.sha256(k_vm_bytes).hexdigest()[:16]})",
        f"Layer 2 r_bc.bin    : {len(r_bc_bytes):,} bytes (SHA256={hashlib.sha256(r_bc_bytes).hexdigest()[:16]})",
        f"Deser Header Consumed: {consumed:,} / {len(r_bc_bytes):,} bytes ({100.0 * consumed / len(r_bc_bytes):.2f}%)",
        f"  Head Entropy      : {ent_head:.4f} bits/byte (r_bc[0:{consumed}])",
        f"  Tail Bytes        : {len(r_bc_bytes) - consumed:,} bytes ({ent_tail:.4f} bits/byte, encrypted/lazy-loaded)",
        f"Constant Buffer y[5]: {summary.get('y5_len', 0):,} bytes | Pool y[6]: {summary.get('y6_total', 0)} entries",
        f"Cleanly Decoded     : {len(strs)} strings, {len(tbls)} tables, {len(nums)} numbers, {len(bools)} booleans",
        f"Unresolved Static   : {len(xors)} runtime-keyed/XOR entries (XOR 366554901 tags={dict(xor_tags)}), {len(errs)} step-limited/err entries",
        "",
        "-" * 78,
        f"1. ALL {len(strs)} CLEANLY RECOVERED STRINGS",
        "-" * 78,
    ]
    for idx_s, off_s, val_s in strs:
        rep.append(f"  S[{int(idx_s):3d}] @ {int(off_s):6d} = {val_s}")

    rep.extend([
        "",
        "-" * 78,
        f"2. ALL {len(tbls)} CLEANLY RECOVERED TABLES (Vector2 / Vector3 / Sub-Proto Descriptors)",
        "-" * 78,
    ])
    for idx_s, off_s, val_s in tbls:
        rep.append(f"  T[{int(idx_s):3d}] @ {int(off_s):6d} = {val_s}")

    rep.extend([
        "",
        "-" * 78,
        f"3. BOOLEANS ({len(bools)}) & NUMBERS ({len(nums)})",
        "-" * 78,
    ])
    for idx_s, off_s, val_s in bools:
        rep.append(f"  B[{int(idx_s):3d}] @ {int(off_s):6d} = {val_s}")
    for idx_s, off_s, val_s in nums:
        rep.append(f"  N[{int(idx_s):3d}] @ {int(off_s):6d} = {val_s}")

    rep.extend([
        "",
        "-" * 78,
        f"4. ENCRYPTED / STEP-LIMITED ENTRIES ({len(xors)} XOR + {len(errs)} ERR)",
        "-" * 78,
    ])
    for idx_s, v_s, dec_s, b0_s in xors:
        rep.append(f"  XOR y6[{int(idx_s):3d}] raw={v_s} (xored_off={dec_s}, tag_b0={b0_s})")
    for idx_s, off_s, msg_s in errs:
        rep.append(f"  ERR y6[{int(idx_s):3d}] @ {int(off_s):6d} : {msg_s}")

    return "\n".join(rep) + "\n", summary


def main() -> None:
    root = Path(__file__).resolve().parent.parent
    parser = argparse.ArgumentParser(description="Static offline deobfuscator for Banana Hub bf_main.lua")
    parser.add_argument(
        "--input",
        type=Path,
        default=root / "banana" / "bf_main.lua",
        help="Path to obfuscated bf_main.lua",
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=root / "banana",
        help="Output directory for deobfuscated files",
    )
    parser.add_argument(
        "--lua",
        type=Path,
        default=root / "tools" / "lua-5.2.4" / "src" / "lua",
        help="Optional local Lua 5.2 binary for sandboxed constant pool extraction",
    )
    parser.add_argument(
        "--dump-raw",
        action="store_true",
        help="Also write raw uncompressed Stage-2 files (K_vm + r_bc)",
    )
    args = parser.parse_args()
    lua_bin = args.lua if args.lua and args.lua.exists() else None
    res = write_outputs(args.input, args.out_dir, lua_bin=lua_bin, dump_raw=args.dump_raw)
    print(f"Layer 1 hashes : RiPA={res['ripa_sha']} ({res['ripa_sha'] and 'OK'}), h6z={res['h6z_sha']}")
    print(f"Layer 2 hashes : K_vm={res['k_vm_len']} bytes ({res['k_vm_sha']}), r_bc={res['r_bc_len']} bytes ({res['r_bc_sha']})")
    print(
        f"K_vm entries   : {res['entries_total']} total -> "
        f"{res['gameplay']} gameplay funcs, {res['primitives']} primitives, "
        f"{res['vm_curried']} curried VM helpers, {res['deser_helpers']} deserializers, {res['vm_execs']} VM executors"
    )
    print(f"Outputs        : {res['funcs_file']}, {res['kvm_file']}, {res['consts_file']}")
    if res["const_stats"]:
        st = res["const_stats"]
        print(
            f"Constants pool : y5={st.get('y5_len')} bytes, y6={st.get('y6_total')} entries "
            f"(str={st.get('str')}, tbl={st.get('tbl')}, num={st.get('num')}, bool={st.get('bool')}, "
            f"err={st.get('err')}, xor={st.get('out_range')})"
        )


if __name__ == "__main__":
    main()
