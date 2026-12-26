# TUS Pro 2027 — Uygulama Mimarisi ve Pilot APK Planı

## 1. Seçilen Yöntem ve Gerekçesi

- **Teknoloji Yığını:** **Flutter 3.50 (Dart 3.14) — Android-Öncelikli, Offline-First Mimari**
  - *Neden Flutter?* Google Play Store için doğrudan optimize edilmiş yüksek performanslı native ARM APK/AAB üretirken, 2. fazda tek kod tabanıyla iOS (App Store) çıkışına hazır kalır.
  - *Offline-First:* Tüm soru bankası, FSRS akıllı kartlar, Doğru/Yanlış setleri ve Hap Föyler `assets/data/content_manifest.json` üzerinden sürümlü olarak **Drift (SQLite)** yerel veritabanına tohumlanır; kullanıcı ilerlemesi (MCQ denemeleri + ekleme-yalnız geçmiş, kart tekrarları, D/Y süreleri, okunan föyler) indeksli SQLite tablolarında, tema/hedef/en iyi seri ayarları ise `shared_preferences` içinde tamamen internetsiz (nöbet odası/bodrum kat uyumlu) saklanır. Branş ve alt konu analitiği SQL `GROUP BY` sorgularıyla hesaplanır.
- **Tıbbi ve Hukuki Güvenlik:**
  - %100 **özgün, ÖSYM-2026 format ikizi** içerik + ders kitabı referansı (*Harrison, Robbins, Katzung, Moore, Nelson, Schwartz, Williams, Lippincott*). ÖSYM telif ihlali yok.
  - Uygulama içinde açık *Eğitim Amaçlıdır / Tıbbi Tavsiye Değildir / ÖSYM ile Resmi Bağ Yoktur* yasal bildirimi.

## 2. Pilot APK (v1.0.0) Kapsamı — 60 Özgün TUS Öğesi (20+20+20)

| Modül | İçerik Adedi | İçerik Dağılımı ve Pedagojik Standart |
| :--- | :---: | :--- |
| **1. Çoktan Seçmeli Vaka & Bilgi Bankası** | **20 Soru** | 2018–2026 ağırlıklarına göre: 10 Temel (Biyokimya 2, Farmakoloji 2, Patoloji 2, Mikrobiyoloji 2, Anatomi 1, Fizyoloji 1) + 10 Klinik (Dahiliye 3, Pediatri 2, Genel Cerrahi 2, Küçük Stajlar 2, Kadın Doğum 1). Her soruda **A–E tüm 5 şık açıklaması**, tuzak uyarısı, Temel↔Klinik köprüsü ve kaynak referansı. |
| **2. FSRS Akıllı Hazırlık Kartları** | **20 Kart** | Yüksek getirili spot + boşluk doldurma + 2026 fark yaratanlar (Skorlama/Sınıflama sistemleri + yeni biyolojik ilaçlar). 4 dereceli (Tekrar / Zor / İyi / Kolay) yerel aralıklı tekrar motoru. |
| **3. Doğru / Yanlış Nöbet Sprinti** | **20 İfade** | 10 saniyelik hızlı tuzak avı; adayların en sık karıştırdığı klasik ayrımlar (*Von Gierke vs McArdle, De Quervain RAIU, CD5+/CD23-, metoprolol süksinat vb.*) + 1 cümlelik net açıklama. |

## 3. Fark Yaratan Uygulama Özellikleri (v1.0.0)

1. **Nöbet Kokpiti (Ana Sayfa):** 2027-1 TUS geri sayım (27 Mart 2027), günlük hedef & seri sayacı, tek dokunuş **Nöbet Modu (10 dk karma seans)**, Karanlık (OLED) / Aydınlık tema geçişi.
2. **Üstünü Çiz (Eleme) & Eleme Kalibrasyonu:** Şıkların yanındaki eleme butonuyla çeldirici üstü çizme; 4 yanlış 1 doğru kuralına göre *"Eleme yaptığında isabet oranın %X"* analitiği.
3. **4 Boyutlu Hata Otopsisi:** Yanlış veya şüpheli sorularda kök neden etiketi (*Bilgi / Dikkat / Yorum / Süre*) + otomatik **Hata Havuzu** filtresi.
4. **Olumsuz Kök & 81 sn Tempo Göstergesi:** "Değildir / Yanlıştır / En az olasıdır" sorularında otomatik dikkat rozeti ve 2026 formatına (100 soru / 135 dk) uygun soru süre ölçeri.
5. **2026/2 Kalibreli Puan & Sıralama Pusulası:** 100 TTBT + 100 KTBT net girişiyle güncel **0,4 / 0,6 ağırlıklı K ve T puanı**, **%5 kesinti anahtarı**, tahmini sıralama ve açılan branş bandı.

## 4. Üretim Fazları

1. **Faz 1 (`v1.0.0-pilot`) ✅:** Flutter mimarisi, 60 özgün yüksek getirili öğe (20+20+20), tüm çekirdek ekranlar, birim/widget testleri, imzalı kurulum APK'sı.
2. **Faz 2 (Çekirdek UX + Kapalı Beta):**
   - **Adım 1 (`v1.1.0`) ✅:** Hap Föyler (21 özet not, 12 branş), branş filtre çipleri ve Branş & Alt Konu Karnesi.
   - **Adım 2 (`v1.2.0`) ✅:** Drift (SQLite) yerel veritabanı göçü, `content_manifest.json`, tek seferlik kayıpsız prefs göçü, SQL `GROUP BY` analitiği ve `tools/validate_content.py`.
   - **Adım 3 (Sırada):** Katman 1 içerik üretimi (TTBT 4 Büyük + Dahiliye → ilk 1.500 MCQ + 2.000 FSRS kart + 500 D/Y).
   - **Adım 4:** 50–100 intörn/pratisyen hekim ile 14 günlük Google Play kapalı testi + hekim doğrulama rozeti sistemi.
3. **Faz 3 (v1.0 Play Store Lansmanı):** 3.000+ soru, 100+100 tam denemeler, Google Play Billing (6 aylık TUS Dönem Paketi), Görsel/Lab Stüdyosu.
