# TUS Kapsamlı Sınav Analizi (2018–2026) ve Google Play Store Uygulama Tasarım Stratejisi

> [!IMPORTANT]
> **Rapor Kapsamı ve Veri Doğrulama Notu (Aralık 2026)**
> Bu rapor; ÖSYM'nin 2021–2026 dönemi resmi TUS başvuru kılavuzları (Tablo 1B), ÖSYM Faaliyet Raporları, ÖSYM 2021 Değerlendirme Raporu, 2026-TUS 1. ve 2. Dönem yerleştirme sayısal bilgileri ile bağımsız TUS soru analiz veri setlerinin (*DoktorBUN 2018–2025*, *Edlyne 2023–2025*, *tusindex 2023–2026/2*, *Rehber Panda 2026/2*) çapraz doğrulanmasıyla 6 faz halinde hazırlanmıştır.

---

## Yönetici Özeti (Executive Summary)

TUS (Tıpta Uzmanlık Eğitimi Giriş Sınavı), 2021'den 2026'ya son 5 yılda **hem rekabet şiddeti hem de soru mimarisi açısından köklü bir dönüşüm** geçirmiştir:

1. **Pazar Patlaması ve Rekabet Sıkışması:** Klinik oturum başvuruları 2021 Mart'ta **19.395** iken 2026 Ağustos'ta **37.109**'a (sınava giren: **34.129**) yükseldi (**+%91 başvuru artışı**). Aynı dönemde herkese açık kontenjanlar 2025 Ağustos'taki 10.063 seviyesinden 2026 Ağustos'ta **8.247**'ye geriledi. Sınava giren her **4,5 hekimden yalnızca 1'i (%21,8)** yerleşebiliyor.
2. **Format ve Puanlama Devrimi (2023–2024):** 24 Eylül 2023 (2023-TUS 2. Dönem) itibarıyla sınav **240 sorudan (120+120, 150 dk)** → **200 soruya (100+100, 135 dk)** indi. Soru başına süre **75 sn → 81 sn**'ye (+%8) çıktı; bu alan ÖSYM tarafından **uzun klinik vaka soruları** için kullanıldı. Ağustos 2024'te puan ağırlıkları **0,3/0,7 → 0,4/0,6** oldu (K puanında Temel Bilimler ağırlığı %30'dan %40'a yükseldi).
3. **"Ağırlıklar Sabit mi, Değişiyor mu?" Sorusunun Net Cevabı:**
   - **Makro (Ders) Düzeyi:** Derslerin yüzdesel payları **neredeyse tamamen sabit** (TTBT'de 4 büyük ders = %72; KTBT'de Dâhiliye Grubu %35, Cerrahi %30, Pediatri %25, Kadın Doğum %10).
   - **Mikro (Alt Konu ve Soru Dili) Düzeyi:** **Ciddi ve ölçülebilir kaymalar var.** Biyokimyada Aminoasit/Proteinler ~%41'e yoğunlaşırken Hücre/Organeller neredeyse sıfırlandı; Anatomide soruların **%69'u klinik vakaya** dönüştü; Farmakoloji ve Dahiliyede **yeni biyolojik ajanlar** ile **skorlama/sınıflama sistemleri** ana eleyici haline geldi; Klinikte branş blokları dağıtılarak karma akışa geçildi.
4. **Adaylar Nerede Kaybediyor?** Resmi ÖSYM verilerinde adayların Temel Bilimler ortalaması (**%43 doğru, %16 boş**), Klinik Bilimler'den (**%53 doğru, %11,1 boş**) 10 puan geride. 2026 sınavlarında ise **Dahiliye (2,00/3 zorluk)**, **Genel Cerrahi (1,80/3)**, **Fizyoloji (1,75/3)** ve **Farmakoloji (4 zor soru)** en yüksek net kaybı üreten alanlar. Asıl sıralama farkını uç 21 zor soru değil, **sınavın %44'ünü oluşturan orta banttaki "2 şık arası / olumsuz kök / çeldirici" hataları** belirliyor.
5. **Google Play Store'daki Büyük Ürün Boşluğu:** Kurumsal dershane paketleri ortalama **18.537 ₺** (tam paketler 84.000–299.500 ₺) ve mobil uygulamaları düşük puanlı (*MY TUSDATA 3,2★*, hâlâ eski 240 soru açıklamalarıyla). Yeni nesil modern uygulamaların en iddialıları (*Tusoskop*, *Medingo*) **iOS-öncelikli**; Android'deki bağımsız uygulamalar ise ya **doğrulanmamış AI soru yığınlarına** ya da **sığ flashcard listelerine** sıkışmış durumda. **Android'de "TUS'un UWorld + AMBOSS + FSRS" standardı henüz sahipsizdir.**

---

## Araştırma Fazları Haritası

```mermaid
flowchart LR
    F1["Faz 1: Sınav Yapısı &amp; Format Değişimi (2018-2026)"] --> F2["Faz 2: Temel Bilimler Yıllara Göre Konu Trendleri"]
    F2 --> F3["Faz 3: Klinik Bilimler Yıllara Göre Konu Trendleri"]
    F3 --> F4["Faz 4: Aday Performansı &amp; Hata Kök Nedenleri"]
    F4 --> F5["Faz 5: Pazar, Fiyatlama &amp; Play Store Rekabet Analizi"]
    F5 --> F6["Faz 6: Yeni Nesil TUS Uygulaması Ürün &amp; MVP Tasarımı"]
```

---

## FAZ 1: TUS Sınav Mimarisi ve Dönemsel Yapısal Değişiklikler (2018–2026)

### 1.1. Kritik Mevzuat ve Format Kırılımları

TUS için bir mobil uygulama tasarlarken sektördeki birçok eski kaynak hâlâ **240 soruluk / 0,3–0,7 katsayılı** eski verilere dayanır. Uygulamanın puan hesaplama, deneme süresi ve çalışma bütçesi motoru aşağıdaki **güncel ÖSYM kurallarına** birebir oturmalıdır:

| Parametre | Eski Dönem (2023 Nisan ve Öncesi) | Güncel Dönem (2023 Eylül – 2026/2027) | Ürün / Sınav Stratejisine Etkisi |
| :--- | :--- | :--- | :--- |
| **Toplam Soru Sayısı** | 240 (120 TTBT + 120 KTBT) | **200 (100 TTBT + 100 KTBT)** | Her 1 sorunun standart puana ve sıralamaya etkisi %20 arttı |
| **Oturum Süresi** | 150 dk + 150 dk | **135 dk + 135 dk** (10:15 ve 14:45) | Soru başına süre **75 sn → 81 sn** (+%8) oldu; uzun vaka kökleri arttı |
| **K Puanı Ağırlığı** | 0,3 TTBT + 0,7 KTBT *(2022/2–2024/1)* | **0,4 TTBT + 0,6 KTBT** *(Ağu 2024+)* | Klinik isteyen aday için Temel Bilimler ağırlığı %33 görece arttı |
| **T Puanı Ağırlığı** | 0,7 TTBT + 0,3 KTBT | **0,6 TTBT + 0,4 KTBT** *(Ağu 2024+)* | Temel branşlarda Klinik performansı hâlâ %40 etkili |
| **Yanlış Cezası** | 4 yanlış = 1 doğru (`D - Y/4`) | **4 yanlış = 1 doğru (`D - Y/4`)** | 2 şık elenmeden yapılan tahmin istatistiksel olarak net kaybettiriyor |
| **Kesinti Kuralı** | %2 kesinti | **%5 kesinti (`× 0,95`)** *(16 Mayıs 2024+)* | İstifa/feragat veya yerleşip başlamama cezası 2,5 kat ağırlaştı |
| **Baraj / Tavan / Dil** | 45 baraj / 85 tavan / ≥50 dil | **45 baraj / 85 tavan / ≥50 YDS-YÖKDİL-TIPDİL** | Dil belgesi 5 yıl geçerli; uygulamada dil barajı hatırlatıcısı şart |
| **Güncel Sağlık Payı** | Belirtilmemiş / düşük | **KTBT'nin yaklaşık %5'i** *(Tablo 1B)* | Güncel kılavuzlar ve yeni onaylı ilaçlar doğrudan müfredat parçası |

### 1.2. Makro Ders Dağılımı: 120 Sorudan 100 Soruya Ne Değişti?

ÖSYM'nin 2026-TUS Başvuru Kılavuzu **Tablo 1B** verileri eski 120 soruluk düzenle karşılaştırıldığında, **ders bazlı yüzdesel ağırlıkların korunduğu** ancak **küçük soru kayıplarının marjinal etkisinin büyüdüğü** görülür:

#### Temel Tıp Bilimleri Testi (TTBT)
| Ders | Eski (120 Soru) | Eski Pay | Güncel (100 Soru) | Güncel Pay | 200 Sorudaki Pay | Sınav Sıra Bandı |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Tıbbi Biyokimya** | 22 | %18,3 | **18** | %18,0 | %9,0 | 29–46 |
| **Tıbbi Mikrobiyoloji** | 22 | %18,3 | **18** | %18,0 | %9,0 | 47–64 |
| **Tıbbi Patoloji** | 22 | %18,3 | **18** | %18,0 | %9,0 | 65–82 |
| **Tıbbi Farmakoloji** | 22 | %18,3 | **18** | %18,0 | %9,0 | 83–100 |
| **Anatomi** | 14 | %11,7 | **13** | %13,0 | %6,5 | 1–13 |
| **Fizyoloji** | 10 | %8,3 | **8** | %8,0 | %4,0 | 21–28 |
| **Histoloji ve Embriyoloji** | 8 | %6,7 | **7** | %7,0 | %3,5 | 14–20 |
| **TTBT TOPLAM** | **120** | **%100** | **100** | **%100** | **%50,0** | **1–100** |

> [!TIP]
> **TTBT'de %72 Kuralı:** Biyokimya, Mikrobiyoloji, Patoloji ve Farmakoloji (18×4 = **72 soru**) Temel Bilimler testinin neredeyse dörtte üçünü oluşturur. Anatomi'nin payı 14/120 (%11,7) → 13/100 (%13,0) ile görece **+%1,3 artan tek ders** olmuştur.

#### Klinik Tıp Bilimleri Testi (KTBT)
| ÖSYM Resmî Grup (Tablo 1B) | Eski (120) | Güncel (100) | Pratik Ders Karşılığı (2023–2026 Ort.) | 2026-TUS 2. Dönem Fiilî Dağılım |
| :--- | :---: | :---: | :--- | :---: |
| **Dâhiliye Grubu** | 42 (%35) | **35 (%35)** | Dahiliye (~23–24) + Dahili Küçük Stajlar (~11–12) | Dahiliye: **24** (+Dahili KS: 11) |
| **Cerrahi Grubu** | 30→36 (%30) | **30 (%30)** | Genel Cerrahi (~20) + Cerrahi Küçük Stajlar (~10) | Genel Cerrahi: **20** (+Cerrahi KS: 10) |
| **Pediatri** | 30 (%25) | **25 (%25)** | Pediatri (**25**) | Pediatri: **25** |
| **Kadın Hastalıkları ve Doğum** | 12 (%10) | **10 (%10)** | Kadın Hastalıkları ve Doğum (**10**) | Kadın Doğum: **10** |
| *(ÖSYM Tablosunda Ayrı Satırı Yok)* | *(~25 KS)* | *(~21–22 KS)* | **Küçük Stajlar Toplamı (15–19 Dal)** | Küçük Stajlar: **21** |
| **KTBT TOPLAM** | **120** | **100** | **100** | **100** |

---

## FAZ 2: Temel Tıp Bilimleri — Yıllara Göre Alt Konu Dağılımı ve Ağırlık Değişimleri (2018–2026)

"Hep aynı konular mı çıkıyor yoksa yıl yıl değişiyor mu?" sorusunun cevabını görmek için **2018–2020 (eski 120 soruluk dönem)** ile **2023–2026 (güncel 100 soruluk dönem)** verilerini ders bazında karşılaştırdık.

### 2.1. Anatomi (14 → 13 Soru) — En Büyük Format Dönüşümü

| Alt Konu | 2018–2022 Ort. (14 Soru) | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | Trend ve Karakter |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Nöroanatomi** | 4,2 | 5 | 5 | 4 | 4 | 3 | **Sarsılmaz #1 (~%32 pay)** |
| **Kaslar** | 2,6 | 3 | 2 | 3 | 2 | 1 | **Çekirdek #2** (Sinir-pleksus korele) |
| **Gastrointestinal Sistem** | 1,5 | 1 | 1 | 1 | 2 | 3 | **Son 2 sınavda yükselişte** |
| **Dolaşım Sistemi** | 2,1 | 1 | 1 | 2 | 0 | 3 | **Oynak (0–3)**, toraks/abdomen komşuluğu |
| **Ürogenital Sistem** | 1,1 | 1 | 2 | 1 | 1 | 1 | **Çok istikrarlı (1–2)** |
| **Solunum Sistemi** | 1,0 | 1 | 2 | 1 | 1 | 1 | **Çok istikrarlı (1–2)** |
| **Kemikler** | 1,2 | 1 | 0 | 1 | 3 | 0 | **Yüksek volatilite (0–3)** |
| **Eklemler** | 0,4 | 0 | 0 | 0 | 0 | 1 | **En düşük getiri (çoğu sınav 0)** |

- **Yıllara Göre Değişim Özeti:** Alt konu hiyerarşisi (Nöroanatomi + Kaslar + GİS/Dolaşım ≈ %65–70) **sabit**; ancak **soru dili kökten değişti**. 2026-TUS 2. Dönem'de 13 Anatomi sorusunun **9'u (%69) klinik vaka/senaryo** (Nutcracker sendromu, yansıyan ağrı, cerrahi landmark, indirekt laringoskopi) formatında geldi. Saf yapı ezberi dönemi bitti.

### 2.2. Fizyoloji, Histoloji ve Embriyoloji (18 → 15 Soru: 8 Fizyo + 7 Histo/Emb)

| Alt Konu | 2018–2022 Ort. (18 Soru) | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | Trend ve Karakter |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Sinir Sistemi** | 3,1 | 3 | 2 | 3 | 2 | 2 | **En istikrarlı #1** (Fizyo+Histo karma) |
| **Doku (Histoloji)** | 1,7 | 3 | 2 | 2 | 2 | 2 | **Payı yükseldi (%10 → %15)** |
| **Genital Sistem & Embriyoloji** | 2,8 | 2 | 3 | 2 | 2 | 3 | **Çok istikrarlı (2–3)** |
| **Hücre** | 1,7 | 0 | 2 | 1 | 2 | 2 | **İstikrarlı çekirdek (1–2)** |
| **Kardiyovasküler Sistem** | 1,4 | 1 | 1 | 1 | 3 | 1 | **Düzenli (1–2, bazen 3)** |
| **Gastrointestinal Sistem** | 1,5 | 2 | 1 | 0 | 1 | 2 | **Orta istikrar (1–2)** |
| **Solunum Sistemi** | 0,8 | 1 | 1 | 1 | 1 | 1 | **2023 sonrası her sınavda tam 1 soru** |
| **Endokrin / Üriner / Hematopoetik** | 3,6 toplam | 3 | 2 | 4 | 1 | 1 | **Dönemsel en çok dalgalanan grup** |
| **Kas** | 1,3 | 0 | 1 | 1 | 1 | 1 | **Düşük ama düzenli (1)** |

- **Kritik Ayrışma (2026/2 Verisi):** Bu blok birleşik çalışılsa da zorlukları taban tabana zıt! **Histoloji-Embriyoloji (1,14/3)** tüm TUS'un **en kolay / en yüksek net getiren** dersiyken (7 soruda 6 kolay), **Fizyoloji (1,75/3)** kavramsal mekanizma, grafik/denge (Starling, karşıt akım, dinlenim zar potansiyeli) ve önermeli/olumsuz soru kökleri yüzünden **Temel Bilimler'in ortalama zorluğu en yüksek dersi** konumunda.

### 2.3. Tıbbi Biyokimya (22 → 18 Soru) — En Sert Konu Yoğunlaşması

| Alt Konu | 2018–2020 Payı (22 Soru) | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | 2023–2025 Payı | Değişim |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Aminoasitler ve Proteinler** | %29,7 *(6,5 soru)* | 6 | 8 | 8 | 8 | 7 | **~%41,1 (7,4 soru)** | **Büyük Yükseliş (+11,4 puan!)** |
| **Lipitler** | %13,7 *(3,0 soru)* | 2 | 6 | 2 | 3 | 2 | **~%16,7 (3,0 soru)** | **Yüksek Dalgalanma (2–6)** |
| **Karbonhidratlar** | %15,9 *(3,5 soru)* | 3 | 2 | 2 | 3 | 3 | **~%14,4 (2,6 soru)** | **Stabil çekirdek** |
| **Hormonlar** | %14,4 *(3,2 soru)* | 3 | 1 | 3 | 2 | 2 | **~%12,2 (2,2 soru)** | **Hafif azalış / stabil** |
| **Nükleik Asitler & Genetik** | %9,8 *(2,2 soru)* | 2 | 1 | 1 | 1 | 1 | **~%6,7 (1,2 soru)** | **Belirgin azalış** |
| **Vitaminler ve Mineraller** | %7,5 *(1,7 soru)* | 0 | 0 | 2 | 1 | 2 | **~%5,6 (1,0 soru)** | **Oynak (0–2)** |
| **Metabolizma (Genel)** | %3,7 *(0,8 soru)* | 1 | 0 | 0 | 0 | 1 | **~%2,2 (0,4 soru)** | **Düşük** |
| **Hücre ve Organeller** | %5,3 *(1,2 soru)* | 1 | 0 | 0 | 0 | 0 | **~%1,1 (0,2 soru)** | **Neredeyse Sıfırlandı!** |

- **Yeni 2026 Trendi:** Klasik metabolizma (Von Gierke, pürin-pirimidin, uncoupler) korunurken, **Klinik Biyokimya ve Preanalitik Evre** (kan alma tüpleri, sinoviyal sıvı kristalleri, tiroid fonksiyon testi yorumu, eser element-enzim eşleşmeleri) hızla yükselişte.

### 2.4. Tıbbi Mikrobiyoloji (22 → 18 Soru) — Bakteriyoloji Payı Arttı

| Alt Konu | 2018–2020 Payı (22 Soru) | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | 2023–2025 Payı | Değişim |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Bakteriyoloji** | %28,1 *(6,2 soru)* | 7 | 6 | 5 | 6 | 8 | **~%35,6 (6,4 soru)** | **Payı +7,5 puan arttı** |
| **Temel Mikrobiyoloji** | %14,4 *(3,2 soru)* | 2 | 4 | 4 | 3 | 2 | **~%16,7 (3,0 soru)** | **Artış (+2,3 puan)** |
| **Viroloji** | %17,4 *(3,8 soru)* | 3 | 3 | 2 | 3 | 3 | **~%15,6 (2,8 soru)** | **Stabil** |
| **Mikoloji** | %14,4 *(3,2 soru)* | 2 | 2 | 3 | 2 | 2 | **~%12,2 (2,2 soru)** | **Hafif azalış, çok stabil** |
| **Parazitoloji** | %12,1 *(2,7 soru)* | 2 | 2 | 2 | 2 | 2 | **~%11,1 (2,0 soru)** | **Saat gibi her sınav tam 2 soru** |
| **İmmünoloji** | %13,6 *(3,0 soru)* | 2 | 1 | 2 | 2 | 1 | **~%8,9 (1,6 soru)** | **Düşüş (-4,7 puan)** |

- **Soru Dili:** 2026/2'de 18 sorunun **11'i kolay** (besiyeri-etken eşleşmeleri, klasik virulans), ancak **%39'u hasta senaryosu**. Ayırıcı zor sorular ise tablo yorumlama ve nadir parazit morfolojisinden (ör. *Cystoisospora belli* ookisti) geliyor.

### 2.5. Tıbbi Patoloji (22 → 18 Soru) — En Homojen Dağılan Ders

Patoloji, 19 alt başlığa **en eşit yayılan** TUS dersidir (2023–2025 ortalamasında **hiçbir tekil organ başlığı 2–3 soruyu geçmez**):
- **Genel Patoloji Çekirdeği (Hücre, İnflamasyon, İmmün, Tamir, Hemodinami, Neoplazi):** Sınav başına **~5–7 soru (%33–38)** — 2018–2020'de %30,1 iken güncel dönemde payını koruyor/artırıyor.
- **Sistemik Patoloji:** GİS (1–3), Kas-İskelet (1–2), Deri (her sınav tam 1!), KVS (1), Üriner (1–2), Meme (1–2), Kadın Genital (1), Hepatobiliyer (1–2), Solunum (1), Hematopoetik (1), Endokrin/Sinir (0–2).
- **Kritik Strateji Farkı:** Biyokimyada 1 başlık (%41) dersi taşırken, **Patolojide tek konuya gömülmek başarısız olur**. Geniş, hızlı, karşılaştırmalı (Crohn vs ÜK, CD marker kombinasyonları, tümör genetiği `CDH1`, `FBN1`, `PTHrP`) tekrarlar yüksek net getirir.

### 2.6. Tıbbi Farmakoloji (22 → 18 Soru) — Temel Bilimlerin En Sert Eleyicisi

| Alt Konu | 2018–2020 Payı (22 Soru) | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | 2023–2025 Payı | Değişim |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Kemoterapötikler (Abx+Onko)** | %28,1 *(6,2 soru)* | 5 | 5 | 5 | 5 | 3 | **~%25,6 (4,6 soru)** | **Sarsılmaz #1** |
| **Santral Sinir Sistemi (SSS)** | %12,2 *(2,7 soru)* | 3 | 4 | 3 | 3 | 3 | **~%17,8 (3,2 soru)** | **Belirgin Yükseliş (+5,6 puan!)** |
| **Endokrin Sistem** | %9,9 *(2,2 soru)* | 2 | 3 | 3 | 2 | 4 | **~%15,6 (2,8 soru)** | **Belirgin Yükseliş (+5,7 puan!)** |
| **Kardiyovasküler Sistem** | %15,2 *(3,3 soru)* | 2 | 1 | 2 | 2 | 2 | **~%10,0 (1,8 soru)** | **Hafif azalış (-5,2 puan)** |
| **Otonom Sinir Sistemi (OSS)** | %11,4 *(2,5 soru)* | 2 | 1 | 1 | 1 | 2 | **~%7,8 (1,4 soru)** | **Azalış** |
| **Genel Farmakoloji** | %6,0 *(1,3 soru)* | 2 | 2 | 1 | 1 | 1 | **~%7,8 (1,4 soru)** | **Stabil** |
| **GİS / Solunum / Toksikoloji** | %12,0 toplam | 2 | 1 | 3 | 3 | 3 | **~%13,3** | **Toksikoloji hafif yükselişte** |
| **Otakoidler + NSAİİ** | %5,2 | 0 | 1 | 0 | 1 | 0 | **~%2,2** | **Neredeyse Sıfırlandı** |

- **2026 Kritik Bulgu:** Farmakoloji, 2026/2'de Temel Bilimler'in **en çok "zor" soru barındıran dersi** oldu (18 soruda **4 zor soru**: *remimazolam*, *beta bloker membran stabilize edici aktivite*, *oksazepam aktif metabolit*, *nefazodon-statin etkileşimi* + biyolojik ajan *bimekizumab / IL-17*). Son 5 yılda ruhsatlanan moleküller klasik kitaplarda olmadığı için adayları eleyen ana kaynak haline geldi.

---

## FAZ 3: Klinik Tıp Bilimleri — Yıllara Göre Alt Konu Dağılımı ve Ağırlık Değişimleri (2018–2026)

### 3.1. Dahiliye (28–30 → 23–24 Soru) — TUS'un En Zorlu ve En Belirleyici Dersi

| Alt Branş | 2018–2020 Payı (~28 Soru) | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | 2026 Ağu | Trend |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **Kardiyoloji** | %14,3 *(4,0)* | 3 | 2 | 3 | 3 | 3 | 3 | **Sarsılmaz #1–2** |
| **Enfeksiyon Hastalıkları** | %12,5 *(3,5)* | 3 | 3 | 3 | 3 | 3 | 4 | **Sarsılmaz #1–2 (son dönem yükselişte)** |
| **Nefroloji** | %11,9 *(3,3)* | 2 | 2 | 2 | 2 | 2 | 3 | **Çok istikrarlı (2–3)** |
| **Göğüs Hastalıkları** | %10,2 *(2,8)* | 2 | 3 | 2 | 2 | 2 | 2 | **Çok istikrarlı (2–3)** |
| **Endokrinoloji** | %9,5 *(2,7)* | 2 | 2 | 2 | 2 | 2 | 2 | **Her sınavda en az 2** |
| **Hepatoloji + GİS** | %16,8 *(4,7)* | 3 | 3 | 3 | 3 | 5 | 3 | **Toplamda 3–5 (GİS 0–2, Hepa 1–3 oynak)** |
| **Romatoloji** | %7,1 *(2,0)* | 2 | 2 | 2 | 2 | 3 | 2 | **Zorluk ve pay artışta** |
| **Hematoloji** | %7,1 *(2,0)* | 2 | 2 | 2 | 2 | 1 | 3 | **Sitogenetik/skorlama ile zorlaştı** |
| **Tıbbi Onkoloji** | %6,5 *(1,8)* | 2 | 2 | 2 | 2 | 1 | 2 | **Hedefe yönelik tedaviler (NTRK vb.)** |
| **Geriatri** | ~%0 *(ayrı değil)* | 1 | 1 | 1 | 1 | 1 | *(entegre)* | **Yeni sabit başlık (her sınav 1 soru!)** |
| **Alerji & İmmünoloji** | %4,1 *(1,2)* | 1 | 1 | 1 | 1 | 0 | *(entegre)* | **En düşük pay (0–1)** |

- **2026 Kırılımı:** 2026/2'de Dahiliye **2,00/3 ortalama zorlukla tüm sınavın en zor dersi** oldu; 200 sorudaki 21 zor sorunun **6'sı tek başına Dahiliye'den** geldi. Zorluğun kaynağı nadir sendromlar değil, **prognostik skorlama ve kılavuz sınıflamaları** (*Hodgkin IPS*, *AIH basitleştirilmiş skoru*, *Kardiyorenal sendrom tipleri*, *WHO maternal KV risk*, *dirençli akromegalide pasireotid*) oldu.

### 3.2. Pediatri (30 → 25 Soru) — En Yüksek Soru Sayısı, En Geniş Dağılım

- **2018–2020 (30 Soru) Liderleri:** Hematoloji (%9,5), Nöroloji (%7,8), Kardiyoloji (%7,3), Yenidoğan (%7,2), Göğüs/Endokrin (%5,6).
- **2023–2026 (25 Soru) Trendleri:**
  - **En İstikrarlı Çekirdek:** Yenidoğan (2–3), Pediatrik Kardiyoloji/KKH (2–3), Pediatrik Nöroloji (2–3), Nefroloji (1–3 — **son dönem yükselişte**), GİS/Hepatoloji (1–2), Endokrinoloji (1–2), Romatoloji (her sınav tam 1!).
  - **Yükselen Başlıklar:** **Çocuk Onkolojisi** (2018–2020'de %2,8 iken 2023–2026'da düzenli **1–2 soru / ~%6**), **Metabolik Hastalıklar** (düzenli **1–2 soru**), **Çocuk Psikiyatrisi** (neredeyse her sınav **1 soru**).
  - **En Oynak Başlıklar:** Bağışıklama/Aşı (0 ile 4 soru arası), Genetik (0–2), Hematoloji (0–2, dönemden döneme sert iniş çıkış).
  - **Yapısal Özellik:** 2026/2'de 25 soru **18 farklı yan dala** dağıldı ve **%60'ı (15/25) vaka sorusu** olarak geldi. Pediatri "derin ve dar" değil, **geniş kapsayıcı + yaşa özgü algoritma** çalışması gerektirir.

### 3.3. Genel Cerrahi (25 → 20 Soru) — Yüksek İstikrarlı Çekirdek + Artan Sınıflama Zorluğu

- **2018–2026 Arası Kaya Gibi Sabit Omurga:**
  - **Temel Cerrahi** (şok, yara iyileşmesi, sıvı-elektrolit, cerrahi metabolizma, travma, yanık): **5–7 soru / 20 (%25–35)** — tek başına dersin üçte biri!
  - **Meme Hastalıkları:** 2018'den 2026'ya **istisnasız neredeyse her sınavda tam 2 soru**!
  - **Hepatobiliyer + Pankreas + Dalak:** Toplam **4–6 soru** (2026/2'de hepatobiliyer tek başına 5 soru + dalak 1).
  - **Kolorektal + Mide + Endokrin Cerrahi (Tiroid/Paratiroid):** Her biri ortalama **1–3 soru**.
  - **Düşük Paylılar:** Apandiks (0–1), Anal Kanal (0–1), Adrenal (0–1), Fıtık (0–1).
- **Zorluk Trendi:** 2026/2'de **1,80/3 ortalama zorlukla** Klinik'in **en zor 2. dersi** (3 zor soru: *Modifiye Hinchey*, *attenüe FAP*, *CDC73/HPT-JT sendromu*).

### 3.4. Kadın Hastalıkları ve Doğum (12 → 10 Soru)

| Alt Konu | 2023 Eyl | 2024 Mar | 2024 Ağu | 2025 Mar | 2025 Ağu | 2026 Mar | Pay |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Obstetri (+Perinatoloji)** | 4 | 4 | 4 | 4 | 3 | 4 | **~%38–40 (Sabit #1)** |
| **Üreme Endokrinolojisi** | 4 | 2 | 2 | 3 | 3 | 3 | **~%28 (Sabit #2)** |
| **Jinekoloji (+Ürojinekoloji)** | 2 | 3 | 1 | 1 | 1 | 2 | **~%17 (Stabil)** |
| **Jinekolojik Onkoloji** | 0 | 1 | 3 | 2 | 3 | 1 | **~%17 (En Oynak: 0–3)** |

### 3.5. Küçük Stajlar (25 → 21–22 Soru) — Gizli "Altın Madeni" (En Yüksek Net/Saat Oranı)

ÖSYM Tablo 1B'de ayrı satırı olmasa da fiilen **Klinik'in %21–22'sini** oluşturan 19 branşın 2023–2026 tablosu net bir **Pareto dağılımı** gösterir:

- **1. Kademe — Çekirdek 5 Dal (~%48 pay, 10–11 soru):** Nöroloji (2–3), Dermatoloji (her sınav tam 2!), Psikiyatri (2), Acil Tıp & Zehirlenmeler (1–2), Ortopedi (1–2).
- **2. Kademe — Düzenli 1–2 Soruluk 10 Dal (~%48 pay, 10–11 soru):** Beyin Cerrahisi (1–2), Kalp-Damar Cerrahisi (1–2), KBB (1–2), Radyoloji (1–2), Göz (1), Üroloji (1), Çocuk Cerrahisi (1), Anestezi (1), Halk Sağlığı (1), FTR (0 veya 2 — salınımlı), Nükleer Tıp (0–1).
- **3. Kademe — Neredeyse Sıfır Pay (<%4):** Göğüs Cerrahisi (0–1), Plastik Cerrahi (son 7 sınavın 5'inde 0, 2026'da 1), **Adli Tıp (son 6 sınavda 0 soru!)**.
- **Stratejik Keşif:** 2026/2'de Küçük Stajlar'ın **ortalama zorluğu 1,52/3** (Klinik'in en kolayı; 21 sorunun 11'i kolay, yalnızca 1'i zor!), ancak **vaka oranı %67** (14/21). Adayların çoğu sona bıraktığı için kolay netleri masada bırakıyor.

---

### 3.6. Yıllara Göre Evrimin Özeti: 4 Yapısal Soru Trendi (2018 → 2026)

```mermaid
flowchart TD
    A["2018-2022 TUS (240 Soru, 75 sn/soru)"] --> B["2023-2026 TUS (200 Soru, 81 sn/soru)"]
    B --> T1["1. Vaka Patlaması: 2026/2'de %40 Vaka (Klinik %50, Anatomi %69)"]
    B --> T2["2. Skorlama &amp; Sınıflama Dalgası: IPS, Hinchey, AIH, WHO KV Risk, Roma"]
    B --> T3["3. Yeni İlaç &amp; Biyolojik Ajanlar: Remimazolam, Bimekizumab, Larotrektinib"]
    B --> T4["4. Karma Akış &amp; Olumsuz Kökler: Branş blokları kalktı, 'değildir/en az olası' arttı"]
```

---

## FAZ 4: Aday Performansı, ÖSYM Sayısal Verileri ve Hata Analizi

### 4.1. Pazar Büyüklüğü ve Rekabet Şiddeti (ÖSYM 2021–2026 Resmi Verileri)

| Dönem | TTBT Başvuru | KTBT Başvuru | Sınava Giren (Sıralamaya Giren) | Herkese Açık Kontenjan | Yerleşen Aday | Yerleşme Oranı |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **2021 Mart** | 19.422 | 19.395 | 18.280 *(KTBT)* | — | — | — |
| **2022 Eylül** | 24.754 | 25.836 | — | — | — | — |
| **2023 Eylül** *(100+100 başlangıcı)* | 27.902 | 28.584 | — | — | — | — |
| **2024 Ağustos** *(0,4/0,6 başlangıcı)* | 31.687 | 31.646 | — | 7.608 | 6.934 | — |
| **2025 Mart** | 30.276 | 30.945 | 26.245 | 8.478 | 7.371 | %28,1 |
| **2025 Ağustos** | 33.407 | 34.252 | 31.411 | 10.063 | 8.261 | %26,3 |
| **2026 Mart** | 32.927 | 34.531 | 29.766 | 9.710 | 8.029 | %27,0 |
| **2026 Ağustos** | **35.930** | **37.109** | **34.129** | **8.247** *(Toplam 8.637)* | **7.446** *(Toplam 7.625)* | **%21,8** |

- **Önemli Pazar Dinamiği:** 2026 Ağustos'ta boş kalan **802 kontenjanın %60'ı** yalnızca 4 branşta (Pediatri 220, Acil Tıp 95, Genel Cerrahi 86, Kadın Doğum 84). Buna karşın Dermatoloji (taban **72,39**), Plastik Cerrahi (**72,08**), Göz (**69,19**), KBB, Psikiyatri, Radyoloji (**59,72**) ve FTR'de **tek bir boş yer bile kalmadı**. Yani TUS'a girenlerin ~%87'si 45 barajını geçiyor ama asıl hedef kitle **63–75+ puan (ilk 5.000 / ilk 1.000)** için yarışan yüksek motivasyonlu hekimler!

### 4.2. Adayların Genel Başarı ve Boş Bırakma Profili

ÖSYM, 2021 Değerlendirme Raporu'ndan bu yana test ortalamalarını ve madde analizlerini kamuya açıklamamaktadır. Elimizdeki son **resmi ÖSYM madde/test istatistikleri (2021-TUS 1. Dönem)** ile **2026/2 kalibrasyonu** birleştirildiğinde çarpıcı bir tablo çıkar:

1. **Temel Bilimler'de Kronik Unutma Açığı (ÖSYM 2021 Resmi Raporu):**
   - **TTBT Ortalaması:** 120 soruda **51,63 doğru (%43,0)**; aday yığılması **32–58 doğru** bandında; **boş bırakma oranı %16,0**. En düşük doğru oranı **%5** (Farmakoloji son soruları), en yüksek boş bırakma **%67**.
   - **KTBT Ortalaması:** 120 soruda **63,95 doğru (%53,3)**; aday yığılması **45–75 doğru** bandında; **boş bırakma oranı %11,1**. En düşük doğru oranı **%3**, en yüksek boş bırakma **%73**.
   - **Yorum:** Adaylar mezuniyet/intörnlük yıllarında klinik pratiğe yakın oldukları için KTBT'de +10 puan daha yüksek başarı gösterirken, 1–3. sınıfta gördükleri TTBT'de ciddi unutma ve çekimserlik (%16 boş) yaşıyorlar.

2. **2026-TUS 2. Dönem Ders Bazlı Zorluk ve Ayrıştırıcılık Haritası (200 Soru Analizi):**

| Sıra (Zorluğa Göre) | Ders | Soru | Kolay | Orta | Zor | Ort. Zorluk (1–3) | Vaka Oranı | Temel Hata Kaynağı |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| 1 | **Dahiliye** | 24 | 6 | 12 | **6** | **2,00** | %50 | Prognostik skorlar, kılavuz eşikleri, tedavi basamağı, atipik sunum |
| 2 | **Genel Cerrahi** | 20 | 7 | 10 | **3** | **1,80** | %25 | Evreleme/sınıflama (Hinchey vb.), cerrahi karar algoritması, sendrom genetiği |
| 3 | **Fizyoloji** | 8 | 2 | 6 | 0 | **1,75** | %12 | Çok basamaklı mekanizma, grafik/denge, önermeli (I-II-III) tuzaklar |
| 4 | **Kadın Doğum** | 10 | 4 | 5 | 1 | **1,70** | %40 | Operatif doğum kuralları, yüksek riskli gebelik protokolleri, hormonal siklus |
| 5 | **Farmakoloji** | 18 | 10 | 4 | **4** | **1,67** | %17 | Yeni/biyolojik ilaçlar, ilaç-ilaç etkileşimleri, aktif metabolit/reseptör detayı |
| 6 | **Biyokimya** | 18 | 7 | 10 | 1 | **1,67** | %17 | Metabolik hız kısıtlayıcı enzim-hastalık bağı, preanalitik/lab yorumu, eser element |
| 7 | **Pediatri** | 25 | 10 | 14 | 1 | **1,64** | **%60** | 18+ alt dala yayılan hacim, yaşa göre değişen tablo/sıvı/aşı kuralları |
| 8 | **Anatomi** | 13 | 6 | 7 | 0 | **1,54** | **%69** | Klinik bulgudan sinir-kök-komşuluk çıkarımı, kesit anatomisi |
| 9 | **Küçük Stajlar** | 21 | **11** | 9 | 1 | **1,52** | **%67** | İhmal/sona bırakma hatası, dermatoloji görsel eksikliği, nöroloji lokalizasyon |
| 10 | **Mikrobiyoloji** | 18 | **11** | 5 | 2 | **1,50** | %39 | Virulans tablosu yorumu, atipik etken/parazit morfoloji ayrımı |
| 11 | **Patoloji** | 18 | **11** | 5 | 2 | **1,50** | %28 | Benzer CD marker/translokasyon karıştırma (ör. sitoplazmik vs yüzey CD3, CD5) |
| 12 | **Histoloji-Embriyoloji** | 7 | **6** | 1 | 0 | **1,14** | %29 | Genellikle yüksek net; temel embriyoloji ayrıntısında dikkatsizlik |

3. **2026-TUS 2. Dönem Net–Puan–Sıralama Hedef Kalibrasyonu (34.129 Aday):**

| Hedef K Puanı | Yaklaşık Toplam Net (200 Soru) | Yaklaşık Sıralama | Açılan Tipik Branş Bandı (Ortanca) |
| :---: | :---: | :---: | :--- |
| **55,0** | ~60 net | ~12.500 | Dahiliye / Aile Hekimliği (alt/orta kurumlar) |
| **60,0** | ~81 net | ~7.750 | Ortopedi, Kardiyoloji, Radyoloji (taban sınırı ~59,7) |
| **65,0** | ~101 net | ~4.250 | Radyoloji (ortanca), Psikiyatri |
| **70,0** | ~121 net | ~1.850 | KBB, Psikiyatri, FTR, Göz (alt kurumlar) |
| **72,7** | **~132 net** | **İlk 1.000 (%3)** | **Göz, Dermatoloji, Plastik Cerrahi giriş bandı** |
| **75,0** | ~141 net | ~490 | Dermatoloji ve Plastik Cerrahi (ortanca) |
| **78,7** | ~156 net | **İlk 100** | Türkiye'nin en üst 100 derecesi |

> [!NOTE]
> **K Puanında Asimetrik Net Değeri:** 0,4 TTBT + 0,6 KTBT ağırlıkları ve standart sapma farkı nedeniyle K puanında **1 Klinik neti ≈ 1,8 Temel netine** eşdeğer puan getirir (yaklaşık **0,39 puan/KTBT neti** vs **0,21 puan/TTBT neti**). Ancak Temel'de 18 soruluk bir dersi boşlamak K puanından ~3 puan (~10 klinik neti!) götürür.

### 4.3. Adayların En Çok Yanlış Yaptığı 6 Bilişsel ve Davranışsal Tuzak

Sınav sonrası aday geri bildirimleri ve TUS hata analizleri, net kaybının yalnızca "bilmemekten" değil, 6 sistematik mekanizmadan doğduğunu gösteriyor:

1. **"2–3 Şık Arasında Kalma" ve Çeldirici Yanılsaması:** 2026/2'de adayların en yaygın şikâyeti bilmedikleri uç sorular değil, **orta banttaki 88 soruda (%44)** doğruya çok yakın "komşu şık" veya "doğru ama eksik" çeldiriciye düşmek oldu (*ör. KML vs Kronik Nötrofilik Lösemi BCR-ABL tuzağı; CD19+ TdT+ vs TdT-; ilk tetkik vs en duyarlı/altın standart tetkik*).
2. **Olumsuz Soru Kökleri ("Değildir / En Az Olasıdır / Yanlıştır"):** 2026 sınavlarında belirgin biçimde artan olumsuz kökler, adayın 5 seçeneğin tamamını doğrulamasını zorunlu kılıyor; yorgunlukla pozitif şıkkı işaretleme hatası yüksek.
3. **Sınıflama, Skorlama ve Eşleştirme Boşluğu:** Mantıkla üretilemeyen skor/kriter setleri (IPS, AIH, Hinchey, Rotterdam, Roma, Vaughan-Williams, WHO maternal risk) ve yeni biyolojik ilaçlar.
4. **Tekrarsız İlerleme (Ebbinghaus Unutma Eğrisi):** 6–12 aylık maratonda pasif kitap okuma / video izleme yüzünden 1. ayda çalışılan Biyokimya veya Anatomi, 6. ayda neredeyse sıfırlanıyor.
5. **Yanlış Bütçeleme (ROI Körlüğü):** Soru ağırlığına bakmadan her derse eşit süre vermek; örneğin Küçük Stajlar (21 kolay-orta soru) veya Temel Cerrahi (5–7 soru) yerine düşük getirili detaylara gömülmek.
6. **4 Yanlış 1 Doğru Kuralında Kalibrasyonsuz Tahmin:** Hiç şık eleyemeden işaretleyip net eritmek (50 yanlış = -12,5 net kaybı!) veya 2–3 şık elediği halde aşırı korkup boş bırakmak.

---

## FAZ 5: Sektör Analizi, Dershane Fiyatları ve Google Play Store Rakip Haritası

### 5.1. Pazarın Ekonomik Çapası (Aralık 2026 Dershane Fiyat Analizi — 1.321 Kaynak)

Türkiye TUS hazırlık pazarı, **yüksek harcama isteğine (WTP) sahip ancak geleneksel fiyatlardan bunalmış** bir kitleden oluşuyor:

| Kaynak Kategorisi | 2026 Fiyat Aralığı | Medyan Fiyat |
| :--- | :---: | :---: |
| **Tekil Soru Bankası Kitabı** | 249 ₺ – 15.450 ₺ | **699 ₺** |
| **Tekil Konu Kitabı** | 130 ₺ – 74.100 ₺ | **839 ₺** |
| **Online Deneme Paketleri** | 399 ₺ – 3.899 ₺ | **999 ₺** |
| **Tekil Video Eğitim** | 239 ₺ – 288.000 ₺ | **3.599 ₺** |
| **Soru / Vaka Kampı** | 950 ₺ – 124.999 ₺ | **4.725 ₺** |
| **Çok Dersli TUS Paketleri (90 paket)** | 1.490 ₺ – 168.000 ₺ *(tam paket 299.500 ₺'ye kadar)* | **18.537 ₺** |

- **Sonuç:** Yıllık **18.000 – 150.000+ ₺** dershane bütçesine kıyasla, aylık **200–350 ₺** veya dönemlik (6 ay) **900–1.500 ₺** / yıllık **1.500–2.500 ₺** bandında yüksek kaliteli bir mobil uygulama, hem dershaneye gidemeyenler için ana motor hem dershaneye gidenler için **vazgeçilmez günlük nöbet/tekrar tamamlayıcısı** olur.

### 5.2. Google Play Store ve Mobil Ekosistem Rakip Matrisi (Aralık 2026)

| Oyuncu / Kategori | Platform | Güçlü Yönleri | Kritik Zayıflıkları / Pazar Boşlukları |
| :--- | :--- | :--- | :--- |
| **Kurumsal Dershaneler** *(MY TUSDATA 3,2★, Tıp Akademisi / ÇTS App, Medotomy, Tusworld)* | Android / iOS / Web | Marka güvencesi, hoca videoları, basılı kitap eşleşmesi | **Kötü mobil UX (3,2★)**, kursiyer/T.C. kilitli erişim, eski 240 soru kalıntıları, pahalı paketler, nöbet arası 5-10 dk mikro-akış eksikliği |
| **TUSBuddy** *(Hibrit Yardımcı & Çıkmış)* | Android / iOS | **ÖSYM'den ücretli telif izniyle çıkmış sorular**, popüler tercih simülasyonu, sesli anlatım | Modern FSRS adaptif tekrar, çeldirici-bazlı UWorld eğitimi ve hata kök-neden analitiği derinliği sınırlı |
| **Tusoskop / Medingo** *(Yeni Nesil MedTech)* | **iOS-Öncelikli** *(Medingo: "Google Play yakında")* | FSRS / genetik tekrar kuyruğu, AI plan, hekim onay rozeti (*Medingo*), 3D atlas | **Android / Google Play Store'da güçlü yerleşik liderlikleri yok!** Türkiye'de Android pazar payı %75+ |
| **TUS SınavBank 2027, TUS Dostu, Dr. TUS, TUS Quiz** *(Bağımsız Soru/Oyun)* | Android | Geniş özellik listesi (oyunlar, düello, pomodoro, offline), düşük fiyat (*TUS Dostu: 199,99 ₺/ay, 999,99 ₺/yıl*) | **Güven ve içerik kalitesi krizi:** "15.000 soru" iddialı ancak tıbbi kaynak/referans şeffaflığı ve hekim denetimi zayıf; yüzeysel/jenerik AI sorusu algısı, düşük organik büyüme (`100+` indirme bandı) |
| **TUSKart, Tusify, Anki + r/tus_king** *(Flashcard)* | Android / iOS | Saf aralıklı tekrar, reklamsız/offline, düşük fiyat | **Parçalı içerik:** *Tusify* sadece 385 kart; *TUSKart* sadece 2 ders; *Anki*'de kurulum zor, kaliteli güncel Türkçe TUS destesi bulmak çok zor |
| **Edlyne** *(Çoklu Sınav Platformu)* | Android / iOS | Temiz arayüz, kısa modüller, Çalışma Arkadaşı, ücretsiz başlangıç | **Yatay/Genel ürün** (YKS, LGS, KPSS, ÖGG, TUS bir arada) — tıbba özel vaka derinliği, laboratuvar/radyoloji görsel stüdyosu, skorlama tabloları ve geniş tıbbi soru havuzu yok |
| **Global Altın Standartlar** *(UWorld, AMBOSS — USMLE)* | Global | **5 şıkkın 5'ini de öğreten çeldirici açıklaması**, klinik karar akışı, yüksek görsel kalite, güven | İngilizce ve USMLE müfredatı — Türkiye TUS soru stiline, ÖSYM ağırlıklarına ve Türkçe tıp terminolojisine uymuyor |

### 5.3. Sektörün Karşılanmamış 5 Ana İhtiyacı ("Neden Yeni Bir Uygulama İndirsinler?")

1. **Android'de Güvenilir, Referanslı, ÖSYM-2026 Tarzı Klinik Vaka Motoru ("Türkiye'nin UWorld'ü"):** Hekimler tek bir yanlış cevap anahtarı gördüklerinde uygulamayı siliyor. Her soruda **Harrison / Robbins / Nelson / Schwartz / Katzung / Williams / Lippincott / Murray + güncel kılavuz referansı** ve **hekim onay rozeti** şart.
2. **Nöbet ve İntörnlük Gerçekliğine Uygun Offline-First Tasarım:** TUS adaylarının çoğunluğu 5–6. sınıf intörn veya acil/DHY pratisyen hekimi. Hastane bodrumunda/serviste internet çekmiyor; masa başında 3 saat blok bulamıyorlar. **5–10 dakikalık "Nöbet Modu" + %100 Offline çalışma + Esnek Seri ("Nöbet Kalkanı")** retention'ı katlar.
3. **Bilgiyi Değil, "2 Şık Arasında Doğru Kararı" Öğreten Çeldirici & Hata Analizi:** Sadece doğru cevabı açıklamak yetmez; **diğer 4 çeldiricinin neden yanlış olduğunu** 1'er satırda göstermek ve kullanıcının yanlışlarını **4 kök nedene (Bilgi / Dikkat-Olumsuz Kök / Yorum-Vaka / Süre)** ayırmak gerekir.
4. **Basılı Kitapların Yetişemediği "2026 Fark Yaratanları" Kalkanı:** **Skorlama & Sınıflama Kartları** (IPS, Hinchey, AIH, Roma, WHO vb.) + **Yeni İlaçlar & Biyolojik Ajanlar Radarı** (monoklonal antikorlar, hedefe yönelik tedaviler) + **Görsel/Lab Tanı Stüdyosu** (EKG, kesit anatomi, patoloji H&E, dermatoloji, preanalitik tüpler).
5. **K/T Puan Ağırlıklı "Kayıp Soru & ROI Koçu":** Kullanıcının hedef branşına (ör. Göz 69+, Plastik 72+, Radyoloji 60+) ve deneme sonuçlarına göre **0,4/0,6 katsayısıyla hangi derse çalışırsa en hızlı +1 puan alacağını** gösteren veri güdümlü günlük plan.

---

## FAZ 6: Google Play Store İçin Yeni Nesil TUS Hazırlık Uygulaması Tasarım Stratejisi

### 6.1. Ürün Konumlandırması (Positioning)

- **Tek Cümlelik Değer Önerisi:** *"Nöbet arasında 10 dakikada bile net artıran, ÖSYM 2026 formatına (100+100 / 0,4–0,6) tam uyumlu, her şıkkı referanslı açıklamalı, FSRS akıllı tekrarlı ve hata kök-neden analizli Android TUS çalışma motoru."*
- **Ne OLMAYACAK?** 100 saatlik hoca videosu çeken klasik bir dershane klonu olmayacak; doğrulamasız "20.000 yapay zeka sorusu" basan şişkin bir bilgi yarışması uygulaması da olmayacak. **Odak: Yüksek yoğunluklu aktif hatırlama, klinik muhakeme, hata kapatma ve net maksimizasyonu.**

### 6.2. Yasal ve Google Play Uyumluluk Stratejisi (Kritik Risk Yönetimi)

> [!WARNING]
> **ÖSYM Telif Hakkı ve Play Store Askıya Alma Riski**
> ÖSYM, TUS sorularının yalnızca **%10'unu** kamuya açık yayımlar; geri kalan %90 telif hakkıyla korunur. İzinsiz "Çıkmış TUS Soruları" barındıran uygulamalar hem yasal yaptırım hem de Google Play DMCA kaldırma riskiyle karşı karşıyadır.
> - **Faz 1 (MVP) Çözümü:** %100 **özgün, ÖSYM-ikizi vaka ve bilgi soruları** + *"Bu kavram son 8 TUS'ta 4 kez yoklandı"* şeklinde **Çıkmış Kavram Frekans Etiketi** (telif ihlali oluşturmadan çıkmış soru analizi değeri sunar!).
> - **Faz 2 (Büyüme) Opsiyonu:** Gelir oluştuğunda TUSBuddy modeli gibi **ÖSYM'den resmi ücretli telif lisansı** alınarak resmi arşiv modülü eklenebilir.
> - **Tıbbi Sorumluluk Reddi (Play Store Sağlık Politikası):** Uygulama içinde ve mağaza sayfasında açıkça *"Yalnızca TUS eğitim ve sınav hazırlığı amaçlıdır; klinik tanı, tedavi veya tıbbi karar destek aracı değildir; ÖSYM ile resmi bağı yoktur"* ibaresi yer almalı (Google Play *Health Content & Services* ve *Misleading Government Claims* politikalarına %100 uyum).

### 6.3. Çekirdek Ürün Mimarisi ve Fark Yaratan 7 Modül

```mermaid
flowchart TD
    U["Aday Profili: Hedef Branş + K/T Puan Türü + Nöbet Takvimi"] --> E["Kayıp Soru &amp; ROI Motoru (0,4/0,6 Ağırlıklı)"]
    E --> M1["1. Nöbet Modu: 5-10 dk Offline Mikro-Seans"]
    E --> M2["2. UWorld-Tarzı ÖSYM-İkizi Soru &amp; Vaka Bankası"]
    E --> M3["3. FSRS Akıllı Spot Kart &amp; Temel-Klinik Köprüsü"]
    E --> M4["4. 2026 Fark Kalkanı: Skorlama / Yeni İlaç / Görsel Stüdyo"]
    E --> M5["5. Gerçek 100+100 (135 dk) Sınav &amp; Eleme Simülatörü"]
    M2 --> H["4 Boyutlu Hata Otopsisi: Bilgi / Dikkat / Yorum / Süre"]
    M5 --> H
    H -->|"Otomatik Kart &amp; Tekrar Kuyruğu"| M3
    H -->|"Haftalık Bütçe Güncelleme"| E
```

#### Modül 1: Hedef Branş & Kayıp Soru (ROI) Motoru
- Onboarding'de aday **hedef branşını** (ör. Dermatoloji 72+, Göz 69+, Radyoloji 60+), **puan türünü (K / T / A)**, **%5 kesinti durumunu** ve **günlük müsait süresini (Normal Gün vs Nöbet Günü)** seçer.
- 20 soruluk kısa bir **Tanı Testi** veya geçmiş deneme net girişi sonrasında sistem her ders için şu metriği hesaplar:
  $$\text{Kayıp Soru Puan Potansiyeli} = (\text{Resmî Soru Sayısı}) \times (1 - \text{Doğru Oranı}) \times (\text{K/T Katsayısı})$$
- **Sonuç:** Adaya *"Bu hafta Küçük Stajlar (Nöroloji+Dermatoloji) + Biyokimya Aminoasit çalışarak +4,2 net (~+1,4 K puanı) kazanabilirsin"* şeklinde somut haftalık yol haritası verir.

#### Modül 2: UWorld-Tarzı Referanslı Soru & Vaka Bankası (5 Şık Çözümlemesi)
- **Her soruda zorunlu standart:**
  1. **Soru Tipi Etiketi:** Vaka / Bilgi / Görsel / Olumsuz Kök ("değildir" kelimesini vurgulayan isteğe bağlı **Dikkat Antrenörü**).
  2. **5 Şıkkın 5'i İçin Ayrı Açıklama:** Doğru şıkkın mekanizması + **diğer 4 çeldiricinin neden elendiği** + *"Hangi durumda o çeldirici doğru olurdu?"* (1 sorudan 5 bilgi öğretme!).
  3. **Sık Karıştırılanlar Karşılaştırma Tablosu:** Örneğin soru B-ALL ise altında otomatik *B-ALL vs T-ALL vs AML vs KLL* mini marker tablosu açılır.
  4. **Temel ↔ Klinik Köprü Kartı:** Örneğin Dahiliye/Genel Cerrahi sorusunun altında ilgili Patoloji/Farmakoloji/Anatomi bağlantısı tek tıkla açılır (2026 entegre soru formatına doğrudan yanıt!).
  5. **Kaynak & Doğrulama Şeffaflığı:** `Ref: Harrison 21e / Robbins 10e • Dr. [İsim] doğruladı • Çıkma Sıklığı: Yüksek (2018-2026)` + tek tıkla *"Hata Bildir"*.

#### Modül 3: 4 Boyutlu Hata Otopsisi ve "Eleme Kalibrasyonu"
- Kullanıcı yanlış yaptığı veya "Emin değilim / 2 şıkta kaldım" diye işaretlediği her soruda tek dokunuşla kök neden seçer:
  - **Bilgi / Unutma** → Sorunun çekirdek bilgisi otomatik **FSRS Tekrar Kuyruğuna** eklenir.
  - **Dikkat / Olumsuz Kök** → "Dikkat Tuzakları" profiline işlenir; olumsuz köklü mini-drill önerilir.
  - **Yorum / Vaka** → Benzer klinik senaryo grubuna yönlendirilir.
  - **Süre** → Soru başına harcanan saniye (81 sn hedefiyle karşılaştırmalı) ısı haritasında gösterilir.
- **TUS'a Özgü "Eleme Kalibrasyonu" Özelliği:** Soru çözerken kullanıcı şıkların üzerine uzun basarak **üstü çizili eleme (strikethrough)** yapar. Sistem ölçer: *"2 şık elediğinde isabet oranın %58 → işaretlemek sana +0,48 net/soru kazandırıyor. Hiç eleme yapmadan işaretlediğinde %14 → boş bırakmalısın!"* — **Bu özellik Türkiye'de hiçbir TUS uygulamasında yok!**

#### Modül 4: "2026 Fark Yaratanlar" Özel Kasası (High-Yield Vault)
2026 TUS analizimizin gösterdiği en yüksek eleyici 3 alan için ayrı hızlı erişim modülleri:
1. **Skorlama, Sınıflama & Evreleme Kartları:** IPS, Modifiye Hinchey, Ranson, Child-Pugh, AIH, Kardiyorenal tipler, WHO maternal KV risk, Roma IV, Rotterdam, Bishop, Vaughan-Williams, TNM kritik eşikleri — interaktif "Kriter Eşleştirme" ve "Vaka Skorla" mini-testleri.
2. **Yeni İlaçlar & Biyolojik Ajanlar Radarı:** Monoklonal antikorlar (`-mab`, `-nib` hedefleri), yeni anestezik/sedatifler (*remimazolam*), hedefe yönelik onkoloji (*larotrektinib*), endokrin (*pasireotid*), immünoloji (*bimekizumab*, *dupilumab*) — her 3 ayda bir güncellenen kompakt kasa.
3. **Görsel & Preanalitik Lab Stüdyosu:** Kesit anatomisi, H&E patoloji/histoloji preparatları, dermatoloji lezyonları, EKG ritimleri, pediatrik döküntü/radyografi, kan alma tüpleri ve asit-baz/TFT laboratuvar yorumları.

#### Modül 5: FSRS (v5) Bilimsel Aralıklı Tekrar Motoru & Nöbet Modu
- Eski SM-2 yerine modern **FSRS (Free Spaced Repetition Scheduler)** algoritması — Anki'nin yeni nesil açık kaynaklı bilimsel motoru; aynı hafıza tutma oranı (%90 retention) için **%20–30 daha az kart tekrarı** gerektirir.
- **Nöbet Modu (5 / 10 / 15 dk):** Tek tuşla "10 dk boşluğum var" seçildiğinde offline çalışan 10 spot kart + 5 kısa vaka sorusu sunar.
- **Nöbet Kalkanı (Streak Freeze):** Hekimin nöbet günlerini takvimde işaretlemesine izin verir; nöbet günü "Asgari Çıta" (ör. sadece 5 dk / 10 kart) ile seri korunur, tükenmişlik ve uygulama terki önlenir.
- **Sesli "Nöbet Yolu" Modu (Faz 2):** Hastane servisine/eve yürürken veya araçta kulaklıkla dinlenebilen 3–5 dakikalık yüksek getirili spot tekrar ses blokları.

#### Modül 6: Gerçek 100+100 ÖSYM Sınav Simülatörü
- Birebir **100 soru / 135 dakika** TTBT ve KTBT denemeleri (81 sn/soru tempo göstergesi, 2. tura bırakma bayrağı, şık üstü çizme, optik aktarım uyarısı).
- **Karma Klinik Akışı Seçeneği:** 2026/2'deki gibi branş blokları karışık gerçekçi mod + klasik branş bloklu mod.
- Sınav sonunda **2026/2 kalibreli K/T/A tahmini puan**, **hedef branşa kalan net mesafesi** ve **ders bazlı kayıp soru ısı haritası**.

#### Modül 7: Güncel Puan, Kontenjan ve Tercih Pusulası (Ücretsiz Trafik Çekici / Acquisition Hook)
- Uygulamaya ücretsiz trafik (ASO + viral paylaşım) çekmek için yerleşik, %100 güncel (2026/2 ÖSYM verili):
  - **K / T / A Puan & Sıralama Hesaplayıcı** (0,4/0,6 ve %5 kesinti destekli),
  - **Hedef Branş Taban Puan & Boş Kontenjan Tarayıcı** (tüm 40+ uzmanlık dalı),
  - **2027 TUS Geri Sayım ve Başvuru/Dil Barajı Takvimi** (27 Mart 2027 & 22 Ağustos 2027).

---

### 6.4. İçerik Üretim Önceliklendirme Planı (80/20 Pareto Yaklaşımı)

Sıfırdan 20.000 kalitesiz soru üretmek yerine, Faz 1–3 araştırmamızın verisine göre **en yüksek getirili çekirdek 3.000 soru + 4.000 FSRS kartı** ile lansman yapılmalı ve kalite takıntıyla korunmalıdır:

| Öncelik Katmanı | Hedef Ders / Alt Konular | Kapsanan Sınav Payı | Neden İlk Sırada? |
| :--- | :--- | :---: | :--- |
| **Katman 1 (Lansman Çekirdeği — İlk 1.500 Soru)** | TTBT 4 Büyük (Biyokimya AA/KH/Lipit, Mikrobiyo Bakteri/Viro, Patoloji Genel+Sistemik, Farmakoloji Kemoterapötik/SSS/Endokrin/Yeni İlaç) + Dahiliye (Kardiyo/Enfeksiyon/Nefro/Göğüs/Endokrin/Skorlar) | **~%55–60** | Puanın omurgasını ve en çok zorlanılan alanları kapsar |
| **Katman 2 (Tam Kapsama — +1.500 Soru)** | Pediatri (Yenidoğan/KKH/Nöro/Hemato/GİS/Nefro/Onko) + Genel Cerrahi (Temel Cerrahi/Meme/Hepatobiliyer/Kolorektal) + Küçük Stajlar İlk 5 (Nöro/Derma/Psikiyatri/Acil/Ortopedi) + Anatomi (Klinik Vaka Nöroanatomi/Kas/GİS) | **~%88–90** | Tam 200 soruluk deneme kalibrasyonuna ulaştırır |
| **Katman 3 (Fark Yaratan Derinlik — +1.500 Soru)** | Kadın Doğum (Obstetri/Endokrin/Jineko/Onko) + Fizyoloji (Mekanizma/Grafik) + Histoloji-Embriyoloji + Kalan 14 Küçük Staj + Görsel & Preanalitik Lab Stüdyosu | **%100** | 70+ derece hedefleyen üst segmenti kilitler |

---

### 6.5. Teknik Mimari, UX İlkeleri ve Monetizasyon Modeli (Google Play Store)

#### Teknik Mimari (Android-Öncelikli, Offline-First)
- **Framework:** **Flutter** (veya Kotlin Multiplatform / Jetpack Compose — ilk hedef Google Play olsa da 6 ay içinde iOS'a açılmak için **Flutter + Drift/SQLite local DB** en yüksek geliştirme hızı ve pürüzsüz 60fps Android performansı verir).
- **Offline-First Senkronizasyon:** Soru paketleri, FSRS tekrar durumu ve görseller yerel SQLite/Drift veritabanında şifreli saklanır; internet gelince buluta (Supabase / Firebase Firestore) arka planda senkronize edilir.
- **Tasarım Dili (Nöbet-Dostu UX):**
  - Varsayılan **Gece / OLED Karanlık Mod** (nöbet odasında göz yormayan düşük mavi ışık paleti) + Aydınlık Mod.
  - **Tek El Kullanım Ergonomisi:** Şıklar, "Üstünü Çiz (Ele)" ve "Sonraki Soru" butonları başparmak bölgesinde.
  - **Sıfır Reklam (Ad-Free):** Hekim kitlesi tam ekran video reklamlardan nefret eder; freemium dönüşümü reklamla değil **değerli içerik ve akıllı analiz derinliği** ile yapılmalıdır.

#### Fiyatlandırma ve Monetizasyon (Google Play Billing)
Adayların sınav döngüsü **6 aylık TUS dönemleri** (Mart & Ağustos) etrafında şekillendiği için abonelik paketleri **TUS takvimine hizalanmalıdır**:

| Paket | Fiyat Bandı (2026–2027 TL) | Kapsam |
| :--- | :---: | :--- |
| **Ücretsiz (Freemium)** | **0 ₺ (Reklamsız)** | Tüm Puan/Sıralama Hesaplama + Taban Puan/Kontenjan Pusulası + 2027 Takvim + Günde 15 soru & 20 FSRS kartı + 1 Tam 100+100 Tanı Denemesi |
| **Aylık Pro** | **249 ₺ / ay** | Sınırsız soru & vaka bankası, tüm FSRS desteleri, 4 Boyutlu Hata Otopsisi, Eleme Kalibrasyonu, 2026 Fark Kasası (Skorlama/Yeni İlaç/Görsel), Offline paketler |
| **TUS Dönem Paketi (6 Ay — Ana Odak)** | **1.099 ₺** *(~183 ₺/ay)* | Bir TUS döneminin tamamı + 6 adet 100+100 Türkiye Geneli Online Deneme + Sınav Sonrası Tercih Pusulası Pro |
| **Yıllık Pro (12 Ay — En Yüksek LTV)** | **1.799 ₺** *(~150 ₺/ay)* | İki TUS dönemi kesintisiz + tüm güncellenen yeni ilaç/kılavuz ekleri |

#### Google Play Store Büyüme ve Güven Stratejisi (Go-to-Market)
1. **ASO (App Store Optimization):** Ana başlık ve açıklamada *"TUS Hazırlık 2027 • Soru Bankası, Vaka & FSRS Kartlar"* — 100+100 güncel format, K/T puan hesaplama, offline çalışma vurgusu.
2. **Tıp Fakültesi Elçi & Topluluk Stratejisi:** Türkiye'deki 120+ tıp fakültesinin 5. ve 6. sınıf WhatsApp/Telegram dönem grupları, *r/MedicalSchoolTurkey*, *r/tus_king*, DoktorBUN forumları ve genç asistan YouTube/Instagram içerik üreticileriyle **ücretsiz "2026/2027 Skorlama & Yeni İlaçlar PDF/Kart Seti"** üzerinden organik indirme hunisi.
3. **Hekim Editör Kurulu Şeffaflığı:** Her sorunun altında doğrulayan hekim/asistan adı ve ders kitabı referansı gösterilerek *"AI-slop değil, hekim onaylı kaynak"* algısının kalıcı inşası.

---

### 6.6. Fazlı Ürün Geliştirme Yol Haritası (Build Roadmap)

| Faz | Süre Hedefi | Teslimatlar ve Çıkış Kriterleri |
| :--- | :---: | :--- |
| **Faz A: Tasarım & Veri Şeması** | 2–3 Hafta | TUS 11 branş / 130+ alt konu taksonomisi, ağırlık matrisi (JSON/DB), UX wireframe'leri (Nöbet Modu, Vaka Çözüm, Hata Otopsisi, FSRS ekranları), 500 çekirdek soru şablonu |
| **Faz B: MVP Geliştirme & Kapalı Beta** | 6–8 Hafta | Offline-first Flutter Android uygulaması, Katman 1 içerik (1.500 referanslı soru + 2.000 FSRS kart + Skorlama/Yeni İlaç Kasası), Puan/Kontenjan Pusulası, Google Play Kapalı Test (50–100 intörn/pratisyen hekimle 2 hafta test — Google Play 14 gün / 12+ test kullanıcısı zorunluluğu dahil!) |
| **Faz C: Google Play Lansman (v1.0)** | 10–12. Hafta | Katman 2 içerik (3.000+ soru, 4.000+ kart, 3 tam 100+100 deneme), Eleme Kalibrasyonu, Google Play Billing abonelikleri, fakülte lansmanı |
| **Faz D: Büyüme & Farklılaşma (v1.5–2.0)** | Lansman + 3–6 Ay | Görsel & Lab Tanı Stüdyosu (radyoloji/patoloji/dermatoloji/EKG), Sesli Nöbet Yolu spotları, Türkiye Geneli Canlı Deneme Ligleri, PDF/Not'tan kişisel FSRS kart üretici, ÖSYM resmi çıkmış soru lisans değerlendirmesi ve iOS sürümü |

---

## Temel Kaynaklar ve Veri Dayanakları

- **ÖSYM Resmi Belgeleri:** 2023-TUS 1. ve 2. Dönem Başvuru Kılavuzları; 2026-TUS 1. ve 2. Dönem Başvuru Kılavuzları (Tablo 1B, §4.2 Puanlama); ÖSYM 2021–2025 Faaliyet Raporları (EK-2); ÖSYM 2021-TUS Değerlendirme Raporu; 2025–2026 TUS Yerleştirme Sayısal Bilgileri; ÖSYM 2027 Sınav Takvimi.
- **Bağımsız TUS Soru ve Dağılım Analizleri:** *tusindex* (2026-TUS 2. Dönem 200-soru tekil analiz, 2023–2026 branş dağılımları, 1.321 kaynaklık Aralık 2026 fiyat analizi), *Edlyne* (Eylül 2023–Ağustos 2025 5 dönemlik konu matrisi ve hata rehberleri), *DoktorBUN* (2018–2025 branş bazlı tarihsel dağılımlar), *Rehber Panda* (2026/2 aday sayısı, kontenjan ve net-sıralama kalibrasyonu), *tustaban* & *UniPubs* (puan formülü ve kesinti takvimi).
- **Akademik Referans:** Aygül Y., Oluçoğlu M., Alpkoçak A. (2024), *"Tıpta Uzmanlık Sınavında (TUS) Büyük Dil Modelleri İnsanlardan Daha mı Başarılı?"*, arXiv:2408.12305v1 (ÖSYM 2021-TUS resmi ortalama doğru ve boş bırakma istatistikleri).
- **Pazar ve Uygulama İncelemesi:** Google Play Store uygulama listeleri ve Aralık 2026 güncellemeleri (*MY TUSDATA*, *ÇTS*, *TUSBuddy*, *TUS Dostu*, *TUS SınavBank 2027*, *TUSKart*, *Tusify*, *TUS Kanıtlı*, *Edlyne*, *Medingo*, *Tusoskop*) ve *r/MedicalSchoolTurkey* / *r/tus_king* topluluk eğilimleri.
