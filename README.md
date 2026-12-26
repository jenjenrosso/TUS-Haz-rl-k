# TUS Pro 2027 — TUS Hazırlık Mobil Uygulaması

![TUS Pro Feature Graphic](brand/play_store_feature_graphic_1024x500.png)

ÖSYM'nin güncel **2026–2027 TUS formatına (100+100 soru, 135+135 dk, 0,4/0,6 puan ağırlıkları, %5 kesinti)** göre tasarlanmış, **%100 offline-first** Android (Flutter) TUS hazırlık uygulaması.

## Depo Yapısı

- `brand/` — Google Play Store `512×512` PNG ikonu, `1024×500` Feature Graphic banner'ı ve şeffaf marka amblemi.
- `docs/TUS_ARASTIRMA_VE_STRATEJI.md` — 2018–2026 yılları TUS soru/konu dağılımı, aday hata analizi, ÖSYM istatistikleri ve Google Play Store ürün stratejisi (6 fazlı rapor).
- `docs/UYGULAMA_PLANI.md` — Teknik mimari, pilot APK kapsamı ve v1.0 Google Play yayın yol haritası.
- `app/` — Flutter 3.50 Android uygulama kaynak kodları.
  - `app/assets/data/mcq_questions.json` — 20 özgün, 5 şık açıklamalı ÖSYM-2026 tarzı çoktan seçmeli soru.
  - `app/assets/data/flashcards.json` — 20 FSRS akıllı hazırlık kartı (skorlamalar, yeni ilaçlar, klinik spotlar).
  - `app/assets/data/true_false.json` — 20 hızlı Doğru/Yanlış "Nöbet Sprinti" tuzak ifadesi.

## Hazır APK İndirme

En güncel derlenmiş Android APK paketlerini (Evrensel APK ve hafif `arm64-v8a` APK) GitHub **Releases** sekmesinden indirebilirsiniz.

## Yerel Kurulum ve APK Derleme

```bash
cd app
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

Derlenen APK dosyası `app/build/app/outputs/flutter-apk/app-release.apk` konumunda üretilir.

> **Yasal Bildirim:** Bu uygulama yalnızca TUS sınav hazırlığı amaçlı eğitim materyalleri sunar; tıbbi tanı, tedavi veya klinik karar destek aracı değildir. ÖSYM ile resmi bir bağı yoktur.
