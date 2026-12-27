#!/usr/bin/env python3
"""TUS Pro 2027 içerik doğrulayıcı (manifest + şema + benzersizlik + rapor).

Kullanım:
    python3 tools/validate_content.py
"""

from __future__ import annotations

import json
import sys
from collections import defaultdict
from pathlib import Path
from typing import Any

REPO_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = REPO_ROOT / "app" / "assets" / "data"
MANIFEST_PATH = DATA_DIR / "content_manifest.json"

VALID_SESSIONS = {"TTBT", "KTBT"}
CANONICAL_BRANCHES = [
    "Anatomi",
    "Fizyoloji",
    "Histoloji-Embriyoloji",
    "Biyokimya",
    "Mikrobiyoloji",
    "Patoloji",
    "Farmakoloji",
    "Dahiliye",
    "Hematoloji",
    "Pediatri",
    "Genel Cerrahi",
    "Kadın Doğum",
    "Küçük Stajlar",
]
BRANCH_SET = set(CANONICAL_BRANCHES)

TYPE_PREFIXES = {
    "mcq": "mcq_",
    "flashcards": "fc_",
    "trueFalse": "tf_",
    "studyNotes": "note_",
}


def is_int(val: Any) -> bool:
    return isinstance(val, int) and not isinstance(val, bool)


def is_non_empty_str(val: Any) -> bool:
    return isinstance(val, str) and bool(val.strip())


def check_required_str(
    item: dict[str, Any], key: str, ctx: str, errors: list[str]
) -> None:
    if not is_non_empty_str(item.get(key)):
        errors.append(f"{ctx}: '{key}' alanı boş olmayan metin olmalıdır.")


def validate_common(
    item: dict[str, Any],
    kind: str,
    file_name: str,
    idx: int,
    seen_ids: dict[str, str],
    errors: list[str],
) -> tuple[str, str | None]:
    prefix = TYPE_PREFIXES[kind]
    item_id = item.get("id")
    ctx = f"{file_name}[{idx}] ({item_id})"

    if not is_non_empty_str(item_id):
        errors.append(f"{file_name}[{idx}]: 'id' boş olmayan metin olmalıdır.")
        item_id = f"<invalid_{kind}_{idx}>"
    else:
        if not item_id.startswith(prefix):
            errors.append(f"{ctx}: ID '{prefix}' öneki ile başlamalıdır.")
        if item_id in seen_ids:
            errors.append(
                f"{ctx}: Tekrarlayan ID (ilk görüldüğü yer: {seen_ids[item_id]})."
            )
        else:
            seen_ids[item_id] = f"{file_name}[{idx}]"

    session = item.get("session")
    if session not in VALID_SESSIONS:
        errors.append(
            f"{ctx}: 'session' TTBT veya KTBT olmalıdır (bulunan: {session!r})."
        )

    branch = item.get("branch")
    if branch not in BRANCH_SET:
        errors.append(
            f"{ctx}: 'branch' {len(CANONICAL_BRANCHES)} kanonik branştan biri olmalıdır (bulunan: {branch!r})."
        )
        branch = None

    return ctx, branch


def validate_mcq(
    item: dict[str, Any],
    ctx: str,
    errors: list[str],
    mcq_subtopics: set[tuple[str, str]],
) -> None:
    for field in (
        "subtopic",
        "frequencyTag",
        "stem",
        "trapNote",
        "bridgeNote",
        "reference",
    ):
        check_required_str(item, field, ctx, errors)

    difficulty = item.get("difficulty")
    if not is_int(difficulty) or difficulty not in {1, 2, 3}:
        errors.append(f"{ctx}: 'difficulty' 1, 2 veya 3 olmalıdır.")

    for bool_field in ("isVignette", "hasNegativeStem"):
        if not isinstance(item.get(bool_field), bool):
            errors.append(f"{ctx}: '{bool_field}' bool olmalıdır.")

    options = item.get("options")
    if not isinstance(options, list) or len(options) != 5:
        errors.append(f"{ctx}: 'options' tam 5 öğe içermelidir.")
        options = []
    else:
        seen_opts: set[str] = set()
        for i, opt in enumerate(options):
            if not is_non_empty_str(opt):
                errors.append(f"{ctx}: options[{i}] boş olamaz.")
                continue
            normalized = opt.strip()
            if normalized in seen_opts:
                errors.append(f"{ctx}: Tekrarlayan şık metni: {normalized!r}.")
            seen_opts.add(normalized)

    correct_idx = item.get("correctIndex")
    if not is_int(correct_idx) or not (0 <= correct_idx <= 4):
        errors.append(f"{ctx}: 'correctIndex' 0..4 aralığında tam sayı olmalıdır.")
        correct_idx = None

    explanations = item.get("optionExplanations")
    if not isinstance(explanations, list) or len(explanations) != 5:
        errors.append(f"{ctx}: 'optionExplanations' tam 5 öğe içermelidir.")
    else:
        for i, exp in enumerate(explanations):
            if not is_non_empty_str(exp):
                errors.append(f"{ctx}: optionExplanations[{i}] boş olamaz.")
                continue
            if correct_idx is not None:
                if item.get("hasNegativeStem") is True:
                    # Olumsuz köklerde ("YANLIŞ İFADE (Doğru cevap):", "YER ALMAZ (Doğru cevap):")
                    # mevcut içerik biçimi korunur; yalnızca doğru şıkta doğru cevap işareti aranır.
                    if i == correct_idx:
                        if "doğru" not in exp.lower():
                            errors.append(
                                f"{ctx}: olumsuz kök optionExplanations[{i}] doğru cevap olduğunu belirtmelidir."
                            )
                    elif "(doğru cevap)" in exp.lower():
                        errors.append(
                            f"{ctx}: çeldirici optionExplanations[{i}] '(Doğru cevap)' ifadesi içeremez."
                        )
                else:
                    expected = "Doğru:" if i == correct_idx else "Yanlış:"
                    if not exp.startswith(expected):
                        errors.append(
                            f"{ctx}: optionExplanations[{i}] '{expected}' ile başlamalıdır."
                        )

    branch = item.get("branch")
    subtopic = item.get("subtopic")
    if branch in BRANCH_SET and is_non_empty_str(subtopic):
        mcq_subtopics.add((branch, subtopic.strip()))


def validate_flashcard(item: dict[str, Any], ctx: str, errors: list[str]) -> None:
    for field in (
        "category",
        "frequencyTag",
        "front",
        "back",
        "comparisonTip",
        "reference",
    ):
        check_required_str(item, field, ctx, errors)


def validate_true_false(item: dict[str, Any], ctx: str, errors: list[str]) -> None:
    for field in ("statement", "explanation", "reference"):
        check_required_str(item, field, ctx, errors)
    if not isinstance(item.get("isTrue"), bool):
        errors.append(f"{ctx}: 'isTrue' bool olmalıdır.")
    subtopic = item.get("subtopic")
    if subtopic is not None and not is_non_empty_str(subtopic):
        errors.append(f"{ctx}: 'subtopic' null veya boş olmayan metin olmalıdır.")


def validate_study_note(
    item: dict[str, Any],
    ctx: str,
    errors: list[str],
    note_subtopics: set[tuple[str, str]],
) -> None:
    for field in (
        "subtopic",
        "title",
        "frequencyTag",
        "summaryLead",
        "trapNote",
        "reference",
    ):
        check_required_str(item, field, ctx, errors)

    if "bridgeNote" in item and not isinstance(item["bridgeNote"], str):
        errors.append(f"{ctx}: 'bridgeNote' metin olmalıdır.")

    reading_minutes = item.get("readingMinutes")
    if not is_int(reading_minutes) or not (1 <= reading_minutes <= 3):
        errors.append(f"{ctx}: 'readingMinutes' 1..3 aralığında tam sayı olmalıdır.")

    key_points = item.get("keyPoints")
    if not isinstance(key_points, list) or len(key_points) < 3:
        errors.append(f"{ctx}: 'keyPoints' en az 3 madde içermelidir.")
    else:
        for i, kp in enumerate(key_points):
            if not is_non_empty_str(kp):
                errors.append(f"{ctx}: keyPoints[{i}] boş olamaz.")

    confusions = item.get("confusions")
    if not isinstance(confusions, list) or len(confusions) < 1:
        errors.append(f"{ctx}: 'confusions' en az 1 karşılaştırma içermelidir.")
    else:
        for i, conf in enumerate(confusions):
            if not isinstance(conf, dict):
                errors.append(f"{ctx}: confusions[{i}] nesne olmalıdır.")
                continue
            for cf in ("title", "left", "right"):
                if not is_non_empty_str(conf.get(cf)):
                    errors.append(
                        f"{ctx}: confusions[{i}].{cf} boş olmayan metin olmalıdır."
                    )

    branch = item.get("branch")
    subtopic = item.get("subtopic")
    if branch in BRANCH_SET and is_non_empty_str(subtopic):
        note_subtopics.add((branch, subtopic.strip()))


def print_summary(counts: dict[str, dict[str, int]]) -> None:
    print("\n=== İçerik Özeti (Tür × Branş) ===")
    col_w = 24
    headers = ["Branş", "MCQ", "Kart", "D/Y", "Föy", "Toplam"]
    print(
        f"{headers[0]:<{col_w}} {headers[1]:>6} {headers[2]:>6} "
        f"{headers[3]:>6} {headers[4]:>6} {headers[5]:>8}"
    )
    print("-" * (col_w + 36))

    totals = {"mcq": 0, "flashcards": 0, "trueFalse": 0, "studyNotes": 0}
    for branch in CANONICAL_BRANCHES:
        m = counts["mcq"][branch]
        f = counts["flashcards"][branch]
        t = counts["trueFalse"][branch]
        n = counts["studyNotes"][branch]
        row_total = m + f + t + n
        totals["mcq"] += m
        totals["flashcards"] += f
        totals["trueFalse"] += t
        totals["studyNotes"] += n
        print(f"{branch:<{col_w}} {m:>6} {f:>6} {t:>6} {n:>6} {row_total:>8}")

    grand_total = sum(totals.values())
    print("-" * (col_w + 36))
    print(
        f"{'TOPLAM':<{col_w}} {totals['mcq']:>6} {totals['flashcards']:>6} "
        f"{totals['trueFalse']:>6} {totals['studyNotes']:>6} {grand_total:>8}"
    )


def main() -> int:
    if not MANIFEST_PATH.exists():
        print(f"HATA: Manifest bulunamadı: {MANIFEST_PATH}")
        return 1

    try:
        manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    except Exception as exc:
        print(f"HATA: Manifest JSON okunamadı: {exc}")
        return 1

    errors: list[str] = []
    warnings: list[str] = []
    seen_ids: dict[str, str] = {}
    seen_texts: dict[str, dict[str, str]] = {k: {} for k in TYPE_PREFIXES}
    primary_text_field = {
        "mcq": "stem",
        "flashcards": "front",
        "trueFalse": "statement",
        "studyNotes": "title",
    }
    counts: dict[str, dict[str, int]] = {
        k: defaultdict(int) for k in TYPE_PREFIXES
    }
    mcq_subtopics: set[tuple[str, str]] = set()
    note_subtopics: set[tuple[str, str]] = set()
    mcq_correct_dist = [0, 0, 0, 0, 0]
    mcq_vignette_count = 0
    mcq_negative_count = 0
    tf_true_count = 0
    tf_false_count = 0

    if not is_int(manifest.get("contentVersion")):
        errors.append("Manifest: 'contentVersion' tam sayı olmalıdır.")

    files_section = manifest.get("files")
    if not isinstance(files_section, dict):
        print("HATA: Manifest 'files' alanı nesne olmalıdır.")
        return 1

    for kind in TYPE_PREFIXES:
        file_list = files_section.get(kind)
        if not isinstance(file_list, list):
            errors.append(f"Manifest: 'files.{kind}' liste olmalıdır.")
            continue

        for file_name in file_list:
            if not is_non_empty_str(file_name):
                errors.append(f"Manifest: 'files.{kind}' geçersiz dosya adı içeriyor.")
                continue
            file_path = DATA_DIR / file_name
            if not file_path.exists():
                errors.append(f"Dosya bulunamadı: {file_path}")
                continue
            try:
                raw_text = file_path.read_text(encoding="utf-8")
                if "\u00ad" in raw_text:
                    errors.append(f"{file_name}: Görünmez soft-hyphen (\\u00ad) karakteri içeriyor.")
                if "**" in raw_text:
                    errors.append(f"{file_name}: Düz Text() içinde ham '**' markdown işareti içeriyor.")
                data = json.loads(raw_text)
            except Exception as exc:
                errors.append(f"{file_name}: JSON okunamadı: {exc}")
                continue
            if not isinstance(data, list):
                errors.append(f"{file_name}: Kök değer JSON dizi olmalıdır.")
                continue

            for idx, item in enumerate(data):
                if not isinstance(item, dict):
                    errors.append(f"{file_name}[{idx}]: Nesne olmalıdır.")
                    continue
                ctx, branch = validate_common(
                    item, kind, file_name, idx, seen_ids, errors
                )
                if branch is not None:
                    counts[kind][branch] += 1

                # Aynı tür içinde birebir tekrarlayan ana metin kontrolü
                text_val = item.get(primary_text_field[kind])
                if is_non_empty_str(text_val):
                    norm = " ".join(text_val.strip().lower().split())
                    if norm in seen_texts[kind]:
                        errors.append(
                            f"{ctx}: Tekrarlayan '{primary_text_field[kind]}' metni "
                            f"(ilk görüldüğü yer: {seen_texts[kind][norm]})."
                        )
                    else:
                        seen_texts[kind][norm] = ctx

                if kind == "mcq":
                    validate_mcq(item, ctx, errors, mcq_subtopics)
                    cidx = item.get("correctIndex")
                    if is_int(cidx) and 0 <= cidx <= 4:
                        mcq_correct_dist[cidx] += 1
                    if item.get("isVignette") is True:
                        mcq_vignette_count += 1
                    if item.get("hasNegativeStem") is True:
                        mcq_negative_count += 1
                elif kind == "flashcards":
                    validate_flashcard(item, ctx, errors)
                elif kind == "trueFalse":
                    validate_true_false(item, ctx, errors)
                    if item.get("isTrue") is True:
                        tf_true_count += 1
                    elif item.get("isTrue") is False:
                        tf_false_count += 1
                elif kind == "studyNotes":
                    validate_study_note(item, ctx, errors, note_subtopics)

    missing_notes = sorted(mcq_subtopics - note_subtopics)
    for branch, subtopic in missing_notes:
        warnings.append(f"Föyü olmayan MCQ alt konusu: {branch} / {subtopic}")

    print_summary(counts)

    total_mcq = sum(counts["mcq"].values())
    total_tf = tf_true_count + tf_false_count
    if total_mcq:
        dist_str = " ".join(
            f"{chr(65 + i)}={mcq_correct_dist[i]}" for i in range(5)
        )
        print(
            f"\nDenge Raporu: MCQ şık dağılımı [{dist_str}] · "
            f"Vaka %{round(100 * mcq_vignette_count / total_mcq)} ({mcq_vignette_count}/{total_mcq}) · "
            f"Olumsuz kök %{round(100 * mcq_negative_count / total_mcq)} ({mcq_negative_count}/{total_mcq})"
        )
    if total_tf:
        print(
            f"              D/Y dağılımı [Doğru={tf_true_count} (%{round(100 * tf_true_count / total_tf)}), "
            f"Yanlış={tf_false_count} (%{round(100 * tf_false_count / total_tf)})]"
        )

    if warnings:
        print(f"\nUYARILAR ({len(warnings)}):")
        for w in warnings:
            print(f"  [!] {w}")

    if errors:
        print(f"\nHATALAR ({len(errors)}):")
        for err in errors:
            print(f"  [X] {err}")
        return 1

    print(
        f"\nDoğrulama başarılı: manifest v{manifest.get('contentVersion')}, "
        f"{len(seen_ids)} öğe, 0 hata, {len(warnings)} uyarı."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
