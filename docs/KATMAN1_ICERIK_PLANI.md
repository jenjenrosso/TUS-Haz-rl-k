# TUS Pro 2027 — Katman 1 İçerik Üretim Planı (Faz 2 / Adım 3)

> **Kapsam:** TTBT 4 Büyük (**Biyokimya, Mikrobiyoloji, Patoloji, Farmakoloji**) + **Dahiliye** (~96/200 güncel soru omurgası, TUS'un ~%55–60 ağırlığı).
> **Hedef (Katman 1 Tamamlandığında):** **1.500 MCQ + 2.000 FSRS Kart + 500 D/Y** (+ her yeni alt konuyu kapsayan Hap Föyler).
> **Dayanak:** `docs/TUS_ARASTIRMA_VE_STRATEJI.md` (Bölüm 2.3–2.6, 3.1 ve 6.4).

---

## 1. Branş Kotaları (2023–2026 ÖSYM Ağırlığına Göre)

| Branş | Sınav Payı | Hedef MCQ | Hedef Kart | Hedef D/Y | Mevcut (Pilot+B1+B2+B3: M/K/D/Föy) | Dosya Adları |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Dahiliye** | 24/96 (%25,0) | 375 | 500 | 125 | **33 / 33 / 23 / 13** *(B2: +20/+20/+10/+5)* | `mcq_dahiliye.json`, `fc_dahiliye.json`, `tf_dahiliye.json`, `notes_dahiliye.json` |
| **Biyokimya** | 18/96 (%18,75) | 280 | 375 | 94 | **22 / 22 / 22 / 12** *(B3: +10/+10/+10/+5)* | `mcq_biyokimya.json`, `fc_biyokimya.json`, `tf_biyokimya.json`, `notes_biyokimya.json` |
| **Mikrobiyoloji** | 18/96 (%18,75) | 280 | 375 | 94 | **22 / 22 / 22 / 12** *(B3: +10/+10/+10/+5)* | `mcq_mikrobiyoloji.json`, `fc_mikrobiyoloji.json`, `tf_mikrobiyoloji.json`, `notes_mikrobiyoloji.json` |
| **Patoloji** | 18/96 (%18,75) | 280 | 375 | 94 | **22 / 21 / 21 / 12** *(B3: +10/+10/+10/+5)* | `mcq_patoloji.json`, `fc_patoloji.json`, `tf_patoloji.json`, `notes_patoloji.json` |
| **Farmakoloji** | 18/96 (%18,75) | 285 | 375 | 93 | **22 / 22 / 22 / 12** *(B3: +10/+10/+10/+5)* | `mcq_farmakoloji.json`, `fc_farmakoloji.json`, `tf_farmakoloji.json`, `notes_farmakoloji.json` |
| **Hematoloji** *(Özel Paket)* | — | *(Yüksek Getiri)* | — | — | **20 / 10 / 10 / 10** *(+50 öğe)* | `mcq_hematoloji.json`, `fc_hematoloji.json`, `tf_hematoloji.json`, `notes_hematoloji.json` |
| **Pediatri** *(Katman 2 Başlangıç)* | — | 420 *(K2)* | 550 *(K2)* | 140 *(K2)* | **17 / 12 / 12 / 7** *(+40 öğe)* | `mcq_pediatri.json`, `fc_pediatri.json`, `tf_pediatri.json`, `notes_pediatri.json` |
| **Genel Cerrahi** *(Katman 2 Başlangıç)* | — | 340 *(K2)* | 450 *(K2)* | 110 *(K2)* | **17 / 12 / 13 / 7** *(+40 öğe)* | `mcq_genel_cerrahi.json`, `fc_genel_cerrahi.json`, `tf_genel_cerrahi.json`, `notes_genel_cerrahi.json` |
| **Diğer 5 Branş** *(Pilot)* | — | *(Katman 2–3)* | — | — | 5 / 6 / 5 / 6 | `mcq_questions.json` vb. |
| **TOPLAM** | — | **1.500** *(K1)* | **2.000** *(K1)* | **500** *(K1)* | **180 / 160 / 150 / 91 (581 öğe)** | **`manifest v6`** |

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
