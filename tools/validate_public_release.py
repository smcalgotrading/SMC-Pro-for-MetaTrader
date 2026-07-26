#!/usr/bin/env python3
"""Fail closed when a public-release package contains risky artifacts or APIs."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FORBIDDEN_EXTENSIONS = {
    ".ex4", ".ex5", ".set", ".csv", ".pkl", ".joblib", ".onnx",
    ".h5", ".pt", ".pth", ".env", ".log", ".zip", ".7z", ".rar",
}
FORBIDDEN_CODE_PATTERNS = {
    "trade API": r"\b(?:OrderSend|OrderClose|OrderModify|OrderDelete)\s*\(",
    "file API": r"\b(?:FileOpen|FileWrite|FileRead|FileDelete|FileMove)\s*\(",
    "network API": r"\bWebRequest\s*\(",
    "DLL import": r"(?m)^\s*#import\b",
    "shell execution": r"\bShellExecute\w*\s*\(",
    "private indicator bridge": r"\biCustom\s*\(",
    "private include path": r"(?i)LightInclude|Security2\.mqh|WriteSituations|ReadPrediction",
    "compiled resource": r"(?m)^\s*#resource\b",
}
REQUIRED_SNIPPETS = (
    "int OnInit()",
    "void OnDeinit(const int reason)",
    "void OnTick()",
    "void OnTimer()",
    "void OnChartEvent(",
    "SYNTHETIC / OFFLINE / NO EXECUTION",
)


def strip_comments_and_strings(text: str) -> str:
    """Keep structure while ignoring braces inside comments and strings."""
    out: list[str] = []
    i = 0
    state = "code"
    while i < len(text):
        c = text[i]
        n = text[i + 1] if i + 1 < len(text) else ""
        if state == "code":
            if c == "/" and n == "/":
                state = "line_comment"; out.extend("  "); i += 2; continue
            if c == "/" and n == "*":
                state = "block_comment"; out.extend("  "); i += 2; continue
            if c == '"':
                state = "string"; out.append(" "); i += 1; continue
            out.append(c); i += 1; continue
        if state == "line_comment":
            if c == "\n": state = "code"; out.append("\n")
            else: out.append(" ")
            i += 1; continue
        if state == "block_comment":
            if c == "*" and n == "/":
                state = "code"; out.extend("  "); i += 2
            else:
                out.append("\n" if c == "\n" else " "); i += 1
            continue
        if state == "string":
            if c == "\\" and n:
                out.extend("  "); i += 2; continue
            if c == '"': state = "code"
            out.append(" "); i += 1
    return "".join(out)


def balanced(text: str, opening: str, closing: str) -> bool:
    depth = 0
    for char in text:
        if char == opening: depth += 1
        elif char == closing:
            depth -= 1
            if depth < 0: return False
    return depth == 0


def main() -> int:
    errors: list[str] = []
    code_files = sorted(ROOT.glob("MQL4/**/*.mq[45h]"))
    if code_files != [ROOT / "MQL4/Experts/SMC_Pro_Public_Demo.mq4"]:
        errors.append(f"Unexpected MQL files: {[str(p.relative_to(ROOT)) for p in code_files]}")

    for path in ROOT.rglob("*"):
        if not path.is_file() or ".git" in path.parts:
            continue
        if path.suffix.lower() in FORBIDDEN_EXTENSIONS:
            errors.append(f"Forbidden artifact: {path.relative_to(ROOT)}")

    for path in code_files:
        text = path.read_text(encoding="utf-8")
        for label, pattern in FORBIDDEN_CODE_PATTERNS.items():
            if re.search(pattern, text):
                errors.append(f"{path.relative_to(ROOT)} contains {label}")
        for snippet in REQUIRED_SNIPPETS:
            if snippet not in text:
                errors.append(f"{path.relative_to(ROOT)} missing required snippet: {snippet}")
        structural = strip_comments_and_strings(text)
        if not balanced(structural, "{", "}"):
            errors.append(f"{path.relative_to(ROOT)} has unbalanced braces")
        if not balanced(structural, "(", ")"):
            errors.append(f"{path.relative_to(ROOT)} has unbalanced parentheses")

    if errors:
        print("PUBLIC RELEASE VALIDATION: FAIL")
        for error in errors:
            print(f"- {error}")
        return 1

    print("PUBLIC RELEASE VALIDATION: PASS")
    print(f"- checked {len(code_files)} standalone MQL4 source file")
    print("- no trading, file, network, DLL, shell, iCustom, resource, or private-include patterns")
    print("- no forbidden runtime, dataset, model, archive, or compiled artifacts")
    print("- structural delimiters and required lifecycle handlers present")
    return 0


if __name__ == "__main__":
    sys.exit(main())
