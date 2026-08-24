from __future__ import annotations

import hashlib
import json
import re
import sys
from pathlib import Path

import fitz


ROOT = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
ERRORS: list[str] = []


def fail(message: str) -> None:
    ERRORS.append(message)


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest().upper()


expected_pka = {
    "labs/01-secure-passwords-ssh/Lab01-Secure-Passwords-and-SSH-Luong-Hai-Long.pka":
        "0C6F15B76BDA6B18477C9F73949B24F488D1F6F706275E5FF661F11D960C70A0",
    "labs/02-server-based-aaa/Lab02-TACACS-and-RADIUS-Luong-Hai-Long-22207056.pka":
        "F0083636EA549317825C8DD907A210CC38034434CF95A979BABE774B5EAD0E01",
    "labs/03-ip-acl-attack-mitigation/Lab03-IP-ACL-Attack-Mitigation-Luong-Hai-Long-22207056.pka":
        "348939117DF8F588F6C5AACF6ABF6F8F83AFC9BB15B6DECB3A1FE895AFE3A4DD",
    "labs/04-layer-2-vlan-security/Lab04-Layer-2-VLAN-Security-Luong-Hai-Long-22207056.pka":
        "C3FF4E83085F8B2C89CF9470E68B151D567ED0E1300D45AB58E37708F904F8AD",
}

found_pka = {path.relative_to(ROOT).as_posix() for path in ROOT.rglob("*.pka")}
if found_pka != set(expected_pka):
    fail(f"Packet Tracer inventory mismatch: {sorted(found_pka)}")

for relative, expected_hash in expected_pka.items():
    path = ROOT / relative
    if not path.is_file():
        fail(f"Missing Packet Tracer artifact: {relative}")
        continue
    actual_hash = sha256(path)
    if actual_hash != expected_hash:
        fail(f"SHA-256 mismatch for {relative}: {actual_hash}")

blocked_extensions = {".7z", ".zip", ".log", ".pyc", ".html", ".htm"}
blocked = [
    path.relative_to(ROOT).as_posix()
    for path in ROOT.rglob("*")
    if path.is_file() and path.suffix.lower() in blocked_extensions
]
if blocked:
    fail(f"Blocked source or cache artifacts found: {blocked}")

dataset_specs = {
    "final-review/primary/quiz_data.json": {
        "section_count": 10,
        "question_count": 97,
        "multiple_choice_count": 94,
        "short_answer_count": 3,
    },
    "final-review/supplemental/quiz_data.json": {
        "section_count": 7,
        "question_count": 230,
        "multiple_choice_count": 222,
        "matching_count": 8,
        "option_count": 979,
        "answer_row_count": 323,
        "image_count": 31,
    },
}

for relative, expected in dataset_specs.items():
    path = ROOT / relative
    try:
        document = json.loads(path.read_text(encoding="utf-8"))["document"]
    except Exception as exc:
        fail(f"Could not read {relative}: {exc}")
        continue
    for field, expected_value in expected.items():
        if document.get(field) != expected_value:
            fail(f"{relative} field {field} is {document.get(field)!r}, expected {expected_value!r}")

supplemental_assets = list((ROOT / "final-review/supplemental/assets").glob("*"))
supplemental_images = [
    path for path in supplemental_assets if path.is_file() and path.suffix.lower() in {".jpg", ".jpeg", ".png"}
]
if len(supplemental_images) != 31:
    fail(f"Supplemental guide has {len(supplemental_images)} source figures; expected 31")

pdf_specs = {
    "labs/01-secure-passwords-ssh/report.pdf": {"pages": None, "min_chars": 1000},
    "final-review/primary/Network-Security-Final-Review-Guide.pdf": {"pages": 39, "min_chars": 30000},
    "final-review/supplemental/Network-Security-Supplemental-Review-Guide.pdf": {
        "pages": 105,
        "min_chars": 80000,
    },
}

pdf_results: dict[str, dict[str, int | list[int]]] = {}
for relative, spec in pdf_specs.items():
    path = ROOT / relative
    if not path.is_file():
        fail(f"Missing PDF: {relative}")
        continue
    try:
        document = fitz.open(path)
    except Exception as exc:
        fail(f"Could not open {relative}: {exc}")
        continue

    expected_pages = spec["pages"]
    if expected_pages is not None and document.page_count != expected_pages:
        fail(f"{relative} has {document.page_count} pages; expected {expected_pages}")

    empty_pages: list[int] = []
    bad_sizes: list[int] = []
    outside_blocks: list[int] = []
    all_text: list[str] = []
    for page_index, page in enumerate(document, start=1):
        rect = page.rect
        if abs(rect.width - 595.28) > 2 or abs(rect.height - 841.89) > 2:
            bad_sizes.append(page_index)
        text_value = page.get_text("text")
        all_text.append(text_value)
        if not text_value.strip():
            empty_pages.append(page_index)
        for block in page.get_text("blocks"):
            x0, y0, x1, y1 = block[:4]
            if x0 < -1 or y0 < -1 or x1 > rect.width + 1 or y1 > rect.height + 1:
                outside_blocks.append(page_index)
                break

    joined = "".join(all_text)
    if len(joined) < int(spec["min_chars"]):
        fail(f"{relative} text layer is unexpectedly short: {len(joined)} characters")
    if "\ufffd" in joined or "????" in joined:
        fail(f"{relative} contains a mojibake marker")
    if empty_pages:
        fail(f"{relative} has empty pages: {empty_pages}")
    if bad_sizes:
        fail(f"{relative} has non-A4 pages: {bad_sizes}")
    if outside_blocks:
        fail(f"{relative} has text blocks outside the page: {outside_blocks}")

    pdf_results[relative] = {
        "pages": document.page_count,
        "bytes": path.stat().st_size,
        "text_characters": len(joined),
        "empty_pages": empty_pages,
    }
    document.close()

required_visuals = {
    "assets/course-hero.svg",
    "assets/final-review/primary-cover.png",
    "assets/final-review/primary-acl.png",
    "assets/final-review/supplemental-cover.png",
    "assets/final-review/supplemental-vpn.png",
    "assets/final-review/supplemental-acl.png",
    "assets/final-review/supplemental-access-control.png",
}
for relative in required_visuals:
    path = ROOT / relative
    if not path.is_file() or path.stat().st_size == 0:
        fail(f"Missing or empty visual: {relative}")

for svg_path in ROOT.rglob("*.svg"):
    svg = svg_path.read_text(encoding="utf-8")
    if any(ord(character) > 127 for character in svg):
        fail(f"SVG contains non-ASCII text: {svg_path.relative_to(ROOT).as_posix()}")
    if "????" in svg or "stroke-dasharray" in svg or "<path" in svg:
        fail(f"SVG contains a blocked rendering pattern: {svg_path.relative_to(ROOT).as_posix()}")

markdown_target_pattern = re.compile(r"\]\(([^)]+)\)|\bsrc=[\"']([^\"']+)[\"']")
for markdown_path in ROOT.rglob("*.md"):
    markdown = markdown_path.read_text(encoding="utf-8")
    for match in markdown_target_pattern.finditer(markdown):
        target = next(value for value in match.groups() if value is not None).strip()
        if target.startswith(("http://", "https://", "mailto:", "tel:", "#")):
            continue
        target_without_anchor = target.split("#", 1)[0]
        if not target_without_anchor:
            continue
        resolved_target = (markdown_path.parent / target_without_anchor).resolve()
        if not resolved_target.exists():
            fail(
                "Broken local Markdown target in "
                f"{markdown_path.relative_to(ROOT).as_posix()}: {target}"
            )

if ERRORS:
    print("Verification failed:")
    for error in ERRORS:
        print(f"- {error}")
    raise SystemExit(1)

print("Verification passed.")
print(json.dumps({"pka_files": len(found_pka), "supplemental_figures": len(supplemental_images), "pdfs": pdf_results}, indent=2))
