# TUS Pro 2027 — Katman 1 İçerik Üretim Planı (Faz 2 / Adım 3)

> **Kapsam:** TTBT 4 Büyük (**Biyokimya, Mikrobiyoloji, Patoloji, Farmakoloji**) + **Dahiliye** (~96/200 güncel soru omurgası, TUS'un ~%55–60 ağırlığı).
> **Hedef (Katman 1 Tamamlandığında):** **1.500 MCQ + 2.000 FSRS Kart + 500 D/Y** (+ her yeni alt konuyu kapsayan Hap Föyler).
> **Dayanak:** `docs/TUS_ARASTIRMA_VE_STRATEJI.md` (Bölüm 2.3–2.6, 3.1 ve 6.4).

---

## 1. Branş Kotaları (2023–2026 ÖSYM Ağırlığına Göre)

| Branş | Sınav Payı | Hedef MCQ | Hedef Kart | Hedef D/Y | Mevcut (Faz 1 + Dahiliye B4 sonrası: M/K/D/Föy) | Dosya Adları |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Dahiliye** | 24/96 (%25,0) | 375 | 500 | 125 | **83 / 93 / 39 / 23** *(B4: +25/+30/+8/+5)* | `mcq_dahiliye.json`, `fc_dahiliye.json`, `tf_dahiliye.json`, `notes_dahiliye.json` |
| **Biyokimya** | 18/96 (%18,75) | 280 | 375 | 94 | **62 / 72 / 27 / 13** *(Faz 1: +50/+60/+15/+6)* | `mcq_biyokimya.json`, `fc_biyokimya.json`, `tf_biyokimya.json`, `notes_biyokimya.json` |
| **Mikrobiyoloji** | 18/96 (%18,75) | 280 | 375 | 94 | **62 / 72 / 27 / 13** *(Faz 1: +50/+60/+15/+6)* | `mcq_mikrobiyoloji.json`, `fc_mikrobiyoloji.json`, `tf_mikrobiyoloji.json`, `notes_mikrobiyoloji.json` |
| **Patoloji** | 18/96 (%18,75) | 280 | 375 | 94 | **62 / 71 / 26 / 13** *(Faz 1: +50/+60/+15/+6)* | `mcq_patoloji.json`, `fc_patoloji.json`, `tf_patoloji.json`, `notes_patoloji.json` |
| **Farmakoloji** | 18/96 (%18,75) | 285 | 375 | 93 | **62 / 72 / 27 / 13** *(Faz 1: +50/+60/+15/+6)* | `mcq_farmakoloji.json`, `fc_farmakoloji.json`, `tf_farmakoloji.json`, `notes_farmakoloji.json` |
| **Hematoloji** *(Özel Paket)* | — | *(Yüksek Getiri)* | — | — | **33 / 20 / 20 / 11** *(84 öğe)* | `mcq_hematoloji.json`, `fc_hematoloji.json`, `tf_hematoloji.json`, `notes_hematoloji.json` |
| **Diğer 7 Branş** *(Pilot)* | — | *(Katman 2–3)* | — | — | 9 / 10 / 10 / 10 | `mcq_questions.json` vb. |
| **TOPLAM** | — | **1.500** | **2.000** | **500** | **373 / 410 / 176 / 96 (1055 öğe)** | **`manifest v9`** |

> **Faz 1 durumu (tamamlandı):** TTBT 4 Büyük branşta (Biyokimya, Mikrobiyoloji, Patoloji, Farmakoloji) her biri 2 mikro-parti halinde toplam **+200 MCQ, +240 FSRS kart, +60 D/Y, +24 Hap Föy** eklendi (her branş +50/+60/+15/+6). Tüm partilerde A–E (`correctIndex 0..4`) dengeli (her biri 5×), 15 vaka (`isVignette`), 5 olumsuz kök (`hasNegativeStem`) ve zorluk 1/2/3 = 5/14/6 dağılımı sağlandı; D/Y partileri 4D/4Y (A) ve 3D/4Y (B) olarak dengelendi. `tools/validate_content.py`: 0 hata, 0 uyarı.
>
> **Dahiliye Batch 3 durumu (tamamlandı):** Dahiliye'ye **+25 MCQ, +30 FSRS kart, +8 D/Y, +5 Hap Föy** eklendi (5 yeni alt konu: Kardiyoloji — Akut Koroner Sendrom ve Aritmiler; Göğüs Hastalıkları — Astım, KOAH ve Pnömoni; Gastroenteroloji — Pankreatit, Peptik Ülser ve İBH; Romatoloji — Gut, RA ve SLE; Endokrinoloji — Tiroid ve Kalsiyum Metabolizması). MCQ dengesi: A–E 5×, 15 vaka (`isVignette`), 5 olumsuz kök (`hasNegativeStem`), zorluk 1/2/3 = 5/14/6; D/Y 4D/4Y. Her yeni MCQ alt konusunun eşleşen bir Hap Föyü mevcut. `tools/validate_content.py`: 0 hata, 0 uyarı.
>
> **Dahiliye Batch 4 durumu (tamamlandı):** Dahiliye'ye **+25 MCQ, +30 FSRS kart, +8 D/Y, +5 Hap Föy** eklendi (5 yeni alt konu: Nefroloji — Glomerüler Hastalıklar ve Kronik Böbrek Hastalığı; Enfeksiyon Hastalıkları — HIV/AIDS ve Fırsatçı Enfeksiyonlar; Hematoloji — Anemi, Hemoglobinopati ve Koagülasyon; Hepatoloji — Viral Hepatitler ve Otoimmün Karaciğer Hastalıkları; Kardiyoloji — Kalp Yetmezliği, Kapak ve Perikard Hastalıkları). MCQ dengesi: A–E 5×, 15 vaka (`isVignette`), 5 olumsuz kök (`hasNegativeStem`), zorluk 1/2/3 = 5/14/6; D/Y 4D/4Y. Her yeni MCQ alt konusunun eşleşen bir Hap Föyü mevcut. `tools/validate_content.py`: 0 hata, 0 uyarı. **Katman 1 hedef ilerlemesi (MCQ): 373 / 1.500 = %24,9.**

---

## 2. Alt Konu Odakları (Batch 1 ve Devamı)

- **Biyokimya:** Aminoasitler & Proteinler (~%41), Lipitler (~%17), Karbonhidratlar (~%14), Hormonlar (~%12), Nükleik Asit/Genetik & Preanalitik Lab (~%16).
- **Mikrobiyoloji:** Bakteriyoloji (~%36), Temel Mikrobiyoloji & Sterilizasyon (~%17), Viroloji (~%16), Mikoloji (~%12), Parazitoloji (~%11), İmmünoloji (~%9).
- **Patoloji:** Genel Patoloji (~%35: hücre hasarı, inflamasyon, hemodinami, neoplazi) + Sistemik Patoloji (~%65: GİS, KVS, böbrek, solunum, kas-iskelet, deri, hepatobiliyer, hematopoetik).
- **Farmakoloji:** Kemoterapötikler/Abx+Onko (~%26), SSS (~%18), Endokrin (~%16), KVS (~%10), Otonom (~%8), Genel Farma & Toksikoloji & Yeni Biyolojikler (~%22).
- **Dahiliye:** Kardiyoloji, Enfeksiyon, Nefroloji, Göğüs, Endokrinoloji, GİS/Hepatoloji, Romatoloji, Hematoloji, Onkoloji, Geriatri + kılavuz skorlama sistemleri.

---

## 3. Sabit Kalite Kuralları ve Doğrulama

1. **ID düzeni:** `mcq_<branş>_<001..>`, `fc_<branş>_<001..>`, `tf_<branş>_<001..>`, `note_<branş>_<001..>` (`biyo`, `mikro`, `pat`, `farm`, `dah`).
2. **%100 Özgünlük:** ÖSYM telifli soruları kopyalanmaz; her öğede güncel standart ders kitabı referansı (*Harrison, Robbins, Katzung, Lippincott, Murray, Nelson vb.*) yer alır.
3. **5 şık açıklaması:** Olumlu köklerde doğru şık `"Doğru:"`, diğerleri `"Yanlış:"` ile başlar; olumsuz köklerde doğru şık `(Doğru cevap)` ile belirtilir.
4. **Denge:** Her partide `A–E` (`correctIndex 0..4`) ve D/Y (`isTrue`) dengeli dağıtılır; %60–70 klinik vaka (`isVignette: true`), ~%20 olumsuz kök (`hasNegativeStem: true`).
5. **Doğrulama kapısı:** Her parti sonrası:
   - `python3 tools/validate_content.py` → **0 hata, 0 uyarı** (yeni her MCQ `(branch, subtopic)` çifti için eşleşen Hap Föy eklenir).
   - `app/assets/data/content_manifest.json` içinde `contentVersion` artırılır.
   - `flutter analyze` → **0 sorun**, `flutter test` → **tümü yeşil**.
   - Kapalı beta öncesi **hekim editör gözden geçirmesi** (doz, kesme değeri, kılavuz güncelliği).
