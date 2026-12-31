# TUS Pro 2027 — TUS Hazırlık Mobil Uygulaması

![TUS Pro Feature Graphic](brand/play_store_feature_graphic_1024x500.png)

ÖSYM'nin güncel **2026–2027 TUS formatına (100+100 soru, 135+135 dk, 0,4/0,6 puan ağırlıkları, %5 kesinti)** göre tasarlanmış, **%100 offline-first** Android (Flutter) TUS hazırlık uygulaması.

## Depo Yapısı

- `brand/` — Google Play Store `512×512` PNG ikonu, `1024×500` Feature Graphic banner'ı ve şeffaf marka amblemi.
- `docs/TUS_ARASTIRMA_VE_STRATEJI.md` — 2018–2026 yılları TUS soru/konu dağılımı, aday hata analizi, ÖSYM istatistikleri ve Google Play Store ürün stratejisi (6 fazlı rapor).
- `docs/UYGULAMA_PLANI.md` — Teknik mimari, pilot APK kapsamı ve v1.0 Google Play yayın yol haritası.
- `app/` — Flutter 3.50 Android uygulama kaynak kodları.
  - `app/assets/data/content_manifest.json` — Sürümlü içerik manifesti (`contentVersion: 11` → **453 MCQ, 470 FSRS kart, 236 D/Y, 126 Hap Föy = 1285 özgün öğe**; 13 TUS branşının tamamı kapsandı).
  - `app/assets/data/mcq_questions.json` + `mcq_*.json` — Pilot + Katman 1 + **Hematoloji Özel** + Pediatri, Genel Cerrahi, Kadın Doğum, Küçük Stajlar, Anatomi, Fizyoloji, Histoloji-Embriyoloji branş paketleri.
  - `app/assets/data/flashcards.json` + `fc_*.json` — FSRS akıllı hazırlık kartları (skorlamalar, yeni ilaçlar, hematoloji & klinik spotlar).
  - `app/assets/data/true_false.json` + `tf_*.json` — Hızlı Doğru/Yanlış "Nöbet Sprinti" tuzak ifadeleri.
  - `app/assets/data/study_notes.json` + `notes_*.json` — 13 branşı (Hematoloji dahil) kapsayan kısa özet çalışma notları ("Hap Föyler").
  - `app/lib/data/` — Drift (SQLite) şeması, sürümlü `ContentSeeder`, tek seferlik `LegacyPrefsMigrator` ve SQL `GROUP BY` analitikli `StudyRepository`.
- `tools/validate_content.py` — İçerik manifesti ve JSON dosyaları için şema, benzersizlik, denge raporu, hijyen ve branş özeti doğrulama betiği.

## Hazır APK İndirme

### v1.3.0 (Yayınlanan APK — 1285 Öğe, 13/13 TUS Branşı, Çözülmemiş Filtresi & UI/Kalite İyileştirmeleri; manifest v11)
- **[TUS-Pro-2027-v1.3.0-arm64-v8a.apk (~20.3 MB — Modern Android telefonlar için önerilen)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.3.0-arm64-v8a.apk)**

### Arşiv
- **[TUS-Pro-2027-v1.2.6-arm64-v8a.apk (20.2 MB — 1055 Öğe, Faz 1 TTBT 4 Büyük + Dahiliye Batch 3/4)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.2.6-arm64-v8a.apk)**
- **[TUS-Pro-2027-v1.2.3-arm64-v8a.apk (19.9 MB — 395 Öğe, Hematoloji Batch 2)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.2.3-arm64-v8a.apk)**
- **[TUS-Pro-2027-v1.2.2-arm64-v8a.apk (19.8 MB — 361 Öğe, Hematoloji Özel Paketi)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.2.2-arm64-v8a.apk)**
- **[TUS-Pro-2027-v1.2.1-arm64-v8a.apk (19.8 MB — 311 Öğe, Katman 1 Batch 1–2)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.2.1-arm64-v8a.apk)**
- **[TUS-Pro-2027-v1.2.0-arm64-v8a.apk (19.7 MB — Drift/SQLite + Hap Föyler, 81 öğe)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.2.0-arm64-v8a.apk)**
- **[TUS-Pro-2027-v1.0.0-pilot-arm64-v8a.apk (17.1 MB)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.0.0-pilot-arm64-v8a.apk)**
- **[TUS-Pro-2027-v1.0.0-pilot-universal.apk (47.9 MB — Tüm Android cihazlar ve emülatörler)](https://github.com/jenjenrosso/TUS-Haz-rl-k/raw/main/releases/TUS-Pro-2027-v1.0.0-pilot-universal.apk)**

## Yerel Kurulum ve APK Derleme

```bash
python3 tools/validate_content.py
cd app
flutter pub get
flutter analyze
flutter test
flutter build apk --release --split-per-abi
```

Derlenen APK dosyası `app/build/app/outputs/flutter-apk/app-release.apk` konumunda üretilir.

> **Yasal Bildirim:** Bu uygulama yalnızca TUS sınav hazırlığı amaçlı eğitim materyalleri sunar; tıbbi tanı, tedavi veya klinik karar destek aracı değildir. ÖSYM ile resmi bir bağı yoktur.
