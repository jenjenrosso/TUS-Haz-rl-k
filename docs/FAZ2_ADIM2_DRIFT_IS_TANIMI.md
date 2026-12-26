# TUS Pro 2027 — Faz 2 / Adım 2 İş Tanımı (`v1.2.0`)
## Drift (SQLite) Veri Katmanına Geçiş + Katman 1 İçerik Hattı Hazırlığı

> **Uygulayıcı:** Gemini Helium
> **Hazırlayan:** Antigravity (v1.1.0 kod denetimi sonrası, 26 Aralık 2026)
> **Depo:** `jenjenrosso/TUS-Haz-rl-k` · Uygulama kökü: `app/`
> **Önce oku:** `README.md`, `docs/UYGULAMA_PLANI.md`, `docs/TUS_ARASTIRMA_VE_STRATEJI.md` (6.4 ve 6.5. bölümler), bu doküman.

---

## 0. Başlangıç Durumu (Devralınan Kod)

| Öğe | Durum |
| :--- | :--- |
| Sürüm | `app/pubspec.yaml` → `1.1.0+2` |
| `v1.1.0` değişiklikleri | **Yerelde hazır, commit edilmemiş** (Hap Föyler, branş çipleri, Branş & Alt Konu Karnesi) |
| İçerik | `app/assets/data/` → `mcq_questions.json` (20), `flashcards.json` (20), `true_false.json` (20), `study_notes.json` (21) |
| Kalıcılık | `shared_preferences` + JSON string (tek bir `StudyStore` `ChangeNotifier` içinde) |
| Kalite | `flutter analyze` 0 sorun · `flutter test` 5/5 geçiyor |

### Mevcut `shared_preferences` anahtarları (göç edilecek)
| Anahtar | Tip | İçerik |
| :--- | :--- | :--- |
| `tus_pro_mcq_attempts_v1` | String (JSON map) | `questionId → McqAttempt.toJson()` |
| `tus_pro_card_reviews_v1` | String (JSON map) | `cardId → CardReviewState.toJson()` |
| `tus_pro_tf_results_v1` | String (JSON map) | `itemId → bool` |
| `tus_pro_tf_times_v1` | String (JSON map) | `itemId → int saniye` |
| `tus_pro_read_notes_v1` | StringList | Okunan föy ID'leri |
| `tus_pro_dark_mode_v1` | bool | **Ayar — prefs'te kalır** |
| `tus_pro_tf_best_streak_v1` | int | **Ayar — prefs'te kalır** |
| `tus_pro_daily_target_v1` | int | **Ayar — prefs'te kalır** |

---

## 1. Hedef ve Kapsam

**Neden?** Faz 2 hedefi 1.500 MCQ + 2.000 kart + 500 D/Y. Şu anki yapı tüm içerik ve ilerlemeyi her yazmada tek bir JSON string olarak baştan serileştiriyor ve analitiği her `build` çağrısında Dart döngüleriyle yeniden hesaplıyor. Bu yapı binlerce öğede yavaşlar ve veri kaybı riskini artırır.

**Bu adımın çıktısı:**
1. İçerik ve kullanıcı ilerlemesi **Drift (SQLite)** içinde, indeksli tablolarda.
2. Mevcut kullanıcı verisi **kayıpsız, tek seferlik** göç ediliyor.
3. Ekranlar (`lib/screens/*`) **değişmeden** çalışıyor — `StudyStore` dış API'si korunuyor (facade).
4. Branş/alt konu analitiği **SQL `GROUP BY`** ile hesaplanıyor.
5. Katman 1 içerik üretimine hazır **içerik manifesti + doğrulama betiği**.

### Kapsam DIŞI (bu adımda yapma)
- UI/UX tasarım değişikliği, yeni ekran, yeni sekme.
- `TusScoreCalculator` değişikliği.
- Gerçek FSRS v5 algoritmasına geçiş (mevcut FSRS-esinli motor aynen taşınır).
- 1.500 soruluk içerik üretimi (sadece hattı ve şemayı hazırla; örnek içerik eklenmez).
- iOS, bulut senkronizasyonu, hesap sistemi, Play Billing.
- Release APK'nın GitHub'a yüklenmesi (kullanıcı onayı olmadan push yapma).

---

## 2. Görev Listesi (Sırayla)

### Görev 0 — `v1.1.0`'ı ayrı commit olarak kapat
- Mevcut çalışma ağacındaki `v1.1.0` değişikliklerini **tek, ayrı bir commit** yap:
  `feat(v1.1.0): Hap Föyler, branş filtreleri ve Branş & Alt Konu Karnesi`
- Bu commit'ten önce `flutter analyze` ve `flutter test` yeşil olmalı.
- Drift işini **yeni bir dalda** yap: `feat/drift-v1.2.0`.
- Push ve tag işlemlerini **kullanıcıya sormadan yapma.**

### Görev 1 — Bağımlılıklar
`app/` içinde (sürümleri `flutter pub add` ile güncel uyumlu olanlardan seç, elle sürüm uydurma):
```bash
flutter pub add drift drift_flutter
flutter pub add dev:drift_dev dev:build_runner
```
- `drift_flutter`, Android için SQLite'ı (`sqlite3_flutter_libs`) zaten getirir; `minSdk 24` uyumludur.
- Host üzerinde unit test için yerel SQLite kütüphanesi gerekir: `sudo apt-get install -y libsqlite3-dev` (VM'de yoksa).
- `analysis_options.yaml` içine üretilen dosyaları hariç tut:
  ```yaml
  analyzer:
    exclude:
      - "**/*.g.dart"
  ```
- Kod üretimi: `dart run build_runner build --delete-conflicting-outputs`
- **Karar:** Üretilen `*.g.dart` dosyası **repoya commit edilir** (APK derlemesi kod üretimine bağımlı olmasın).

### Görev 2 — Veritabanı şeması
Yeni dosyalar:
```
app/lib/data/db/tus_database.dart        # @DriftDatabase, tablolar, migration
app/lib/data/db/tus_database.g.dart      # üretilir
app/lib/data/db/connection.dart          # driftDatabase(name: 'tus_pro') açılışı
app/lib/data/content_seeder.dart         # asset JSON → DB tohumlama
app/lib/data/legacy_prefs_migrator.dart  # shared_preferences → DB tek seferlik göç
app/lib/data/study_repository.dart       # tüm sorgular ve yazmalar
```

`schemaVersion = 1`. Tablolar (Drift sınıf adları serbest, kolon anlamları zorunlu):

#### 2.1 İçerik tabloları (asset'ten tohumlanır, kullanıcı tarafından değiştirilmez)
| Tablo | Kolonlar | İndeksler |
| :--- | :--- | :--- |
| `content_meta` | `key TEXT PK`, `value TEXT` | — |
| `mcq_questions` | `id TEXT PK`, `session`, `branch`, `subtopic`, `difficulty INT`, `is_vignette BOOL`, `has_negative_stem BOOL`, `frequency_tag`, `stem`, `options_json`, `correct_index INT`, `option_explanations_json`, `trap_note`, `bridge_note`, `reference`, `sort_order INT` | `(branch)`, `(session, branch)`, `(branch, subtopic)` |
| `flashcards` | `id PK`, `session`, `branch`, `category`, `frequency_tag`, `front`, `back`, `comparison_tip`, `reference`, `sort_order` | `(branch)`, `(session, branch)` |
| `true_false_items` | `id PK`, `session`, `branch`, `subtopic TEXT NULL` *(yeni, opsiyonel)*, `statement`, `is_true BOOL`, `explanation`, `reference`, `sort_order` | `(branch)` |
| `study_notes` | `id PK`, `session`, `branch`, `subtopic`, `title`, `reading_minutes INT`, `frequency_tag`, `summary_lead`, `key_points_json`, `confusions_json`, `trap_note`, `bridge_note`, `reference`, `sort_order` | `(branch)`, `(branch, subtopic)` |

- Liste alanları (`options`, `optionExplanations`, `keyPoints`, `confusions`) JSON string olarak saklanır; Drift `TypeConverter` kullanılabilir.
- `sort_order` = asset dosyasındaki sıra; tüm listeler bu sırayla döner (mevcut ekran sırası bozulmasın).

#### 2.2 İlerleme tabloları (kullanıcı verisi)
| Tablo | Kolonlar | Not |
| :--- | :--- | :--- |
| `mcq_attempts` | `question_id TEXT PK`, `selected_index`, `is_correct BOOL`, `eliminated_count`, `seconds_spent`, `autopsy_type TEXT NULL`, `answered_at INT (ms)` | **Son deneme** semantiği korunur (bugünkü `Map<id, McqAttempt>` ile aynı). |
| `mcq_attempt_log` | `id INT PK autoincrement`, `question_id`, `selected_index`, `is_correct`, `eliminated_count`, `seconds_spent`, `answered_at` | **Ekleme-yalnız geçmiş.** Şimdi UI'da kullanılmaz; Faz 3 deneme/ilerleme grafikleri için şema göçü gerekmesin diye şimdiden yazılır. |
| `card_reviews` | `card_id TEXT PK`, `reps`, `stability_days REAL`, `last_rating TEXT`, `due_at INT (ms)`, `reviewed_at INT` | |
| `tf_results` | `item_id TEXT PK`, `is_correct BOOL`, `seconds_spent INT NULL`, `answered_at INT` | `tus_pro_tf_times_v1` buraya birleşir. |
| `read_notes` | `note_id TEXT PK`, `read_at INT` | |

- İlerleme tablolarında içerik tablolarına **foreign key / cascade KULLANMA.** İçerik güncellemesinde bir öğe silinirse ilerleme kaydı yetim kalır; analitik sorguları `INNER JOIN` ile bunları zaten dışarıda bırakır (bugünkü davranışla aynı).

### Görev 3 — İçerik manifesti ve tohumlama (`ContentSeeder`)
1. Yeni dosya `app/assets/data/content_manifest.json`:
   ```json
   {
     "contentVersion": 2,
     "files": {
       "mcq": ["mcq_questions.json"],
       "flashcards": ["flashcards.json"],
       "trueFalse": ["true_false.json"],
       "studyNotes": ["study_notes.json"]
     }
   }
   ```
   - Her tür için **dosya listesi** desteklenmeli (Katman 1'de `mcq_biyokimya.json`, `mcq_dahiliye.json` vb. olarak bölünecek).
   - `pubspec.yaml` zaten `assets/data/` klasörünü kapsıyor; yeni dosya otomatik paketlenir.
2. Açılışta: `content_meta['content_version']` ≠ manifest `contentVersion` ise **tek transaction** içinde:
   - Tüm içerik satırlarını `insertOnConflictUpdate` ile yaz (`batch` kullan).
   - Manifestte artık olmayan içerik ID'lerini içerik tablolarından sil (**ilerleme tablolarına dokunma**).
   - `content_version` ve `seeded_at` değerlerini güncelle.
3. Sürüm aynıysa tohumlama **atlanır** (soğuk açılışı yavaşlatmasın).
4. Bir dosya bozuksa (JSON parse/şema hatası) transaction geri alınır, önceki içerik korunur ve hata `debugPrint` ile loglanır; uygulama çökmemeli.

### Görev 4 — Eski verinin tek seferlik göçü (`LegacyPrefsMigrator`)
- Bayrak: `tus_pro_migrated_to_drift_v1` (bool, prefs).
- Bayrak yoksa: Bölüm 0'daki 5 ilerleme anahtarını oku → ilgili tablolara **tek transaction** içinde yaz → bayrağı `true` yap.
  - `McqAttempt.timestampMs` → `answered_at`; `mcq_attempt_log`'a da birer satır yaz.
  - `tf_results` + `tf_times` → aynı satırda birleşir.
  - `read_notes.read_at` için göç anının zaman damgasını kullan.
- Bozuk/eksik JSON tek kaydı atlatır, göçün tamamını durdurmaz.
- **Eski anahtarları SİLME.** Geri dönüş güvenliği için `v1.3.0`'a kadar kalacaklar (bunu kodda `// TODO(v1.3.0)` yorumuyla belirt).
- Göç idempotent olmalı (iki kez çalışsa bile kayıt çoğalmamalı — `insertOnConflictUpdate`).
- Sıra: **önce tohumlama, sonra göç.**

### Görev 5 — `StudyRepository` (tüm SQL burada)
Asgari metotlar:
```dart
Future<List<McqQuestion>> loadMcqs();            // sort_order sıralı
Future<List<FlashcardItem>> loadFlashcards();
Future<List<TrueFalseItem>> loadTrueFalses();
Future<List<StudyNote>> loadStudyNotes();

Future<Map<String, McqAttempt>> loadMcqAttempts();
Future<Map<String, CardReviewState>> loadCardReviews();
Future<Map<String, bool>> loadTfResults();
Future<Map<String, int>> loadTfTimes();
Future<Set<String>> loadReadNoteIds();

Future<void> upsertMcqAttempt(McqAttempt a);      // + mcq_attempt_log'a ekle
Future<void> setMcqAutopsy(String questionId, ErrorAutopsyType type);
Future<void> upsertCardReview(CardReviewState s);
Future<void> upsertTfResult(String itemId, bool isCorrect, int? seconds);
Future<void> setNoteRead(String noteId, bool read);
Future<void> clearAllProgress();                 // 5 ilerleme tablosu, tek transaction

Future<List<BranchPerformance>> computeBranchPerformances(); // SQL GROUP BY
```

**`computeBranchPerformances` kuralları (bugünkü Dart sonucu ile birebir aynı olmalı):**
- MCQ: `mcq_attempts INNER JOIN mcq_questions` → `branch` ve `(branch, subtopic)` bazında doğru/yanlış sayısı ve `seconds_spent > 0` olanların ortalaması.
- D/Y: `tf_results INNER JOIN true_false_items` → `branch` bazında doğru/yanlış; `seconds_spent > 0` olanlar ortalamaya girer.
- Branş ortalama süresi = MCQ + D/Y süreli kayıtların **birleşik** ortalaması (ortalamaların ortalaması DEĞİL).
- Alt konu listesi yalnızca MCQ'dan gelir (D/Y `subtopic` şu an boş).
- Sıralama: başarı oranı artan → toplam sayı azalan → branş adı. Alt konular: başarı artan → toplam azalan.
- `session` değeri o branşın ilk görülen içerik satırından gelir.

### Görev 6 — `StudyStore`'u facade'a çevir (ekranlar değişmeyecek)
- Kurucu: `StudyStore({TusDatabase? database})` — testlerde `NativeDatabase.memory()` enjekte edilebilsin; verilmezse `openConnection()` kullanılır.
- `initialize()` sırası: DB aç → `ContentSeeder` → `LegacyPrefsMigrator` → içerik ve ilerlemeyi belleğe yükle → `computeBranchPerformances()` önbelleğe al → `_isLoaded = true` → `notifyListeners()`.
- **Senkron getter'lar korunur** (`mcqs`, `mcqAttempts`, `branchPerformances`, `strongestBranch`, `weakestBranch`, `subtopicPerformances`, `findNoteFor`, `readNotesCount`, `eliminationAccuracyRate`, `autopsyDistribution`, `wrongPoolQuestions`, vb.). Bunlar bellek önbelleğinden döner.
- Her yazma metodu: önbelleği güncelle → `notifyListeners()` (UI anında tepki versin) → DB'ye yaz → analitik önbelleğini `computeBranchPerformances()` ile yenile → tekrar `notifyListeners()`.
- `rateFlashcard` içindeki FSRS-esinli aralık hesabı **birebir aynı** kalmalı.
- Ayarlar (`isDarkMode`, `bestTfStreak`, `dailyTarget`) `shared_preferences`'ta kalır.
- `dispose()` sahip olduğu DB'yi kapatmalı (`database.close()`).
- **Drift `watch()` stream'leri kullanma** — tek seferlik sorgular yeterli; stream'ler widget testlerinde bekleyen zamanlayıcı hatalarına yol açıyor.
- `lib/screens/*` dosyalarında değişiklik **gerekmemeli**. Zorunlu olursa yalnızca imza uyumu için minimum değişiklik yap ve nedenini commit mesajında yaz.

### Görev 7 — İçerik doğrulama betiği (Katman 1 hazırlığı)
Yeni dosya: `tools/validate_content.py` (yalnızca Python standart kütüphanesi). Manifesti okuyup tüm dosyaları doğrular, hata varsa `exit 1` ile çıkar:
- Tüm türlerde ID'ler benzersiz (dosyalar arası dahil); ID biçimi: `mcq_`, `fc_`, `tf_`, `note_` öneki.
- `session ∈ {TTBT, KTBT}`; `branch` aşağıdaki **12 kanonik branştan biri**:
  `Anatomi, Fizyoloji, Histoloji-Embriyoloji, Biyokimya, Mikrobiyoloji, Patoloji, Farmakoloji, Dahiliye, Pediatri, Genel Cerrahi, Kadın Doğum, Küçük Stajlar`
- MCQ: tam 5 `options`, tam 5 `optionExplanations`, `0 ≤ correctIndex ≤ 4`, `difficulty ∈ {1,2,3}`, boş olmayan `trapNote` / `bridgeNote` / `reference`; doğru şık açıklaması `"Doğru:"`, diğerleri `"Yanlış:"` ile başlar.
- Aynı MCQ'da birebir tekrar eden şık metni olmamalı.
- Kart / D/Y / föy için zorunlu alanlar dolu; föyde `keyPoints ≥ 3`, `confusions ≥ 1`, `readingMinutes ∈ 1..3`.
- **Uyarı (hata değil):** föyü olmayan `(branch, subtopic)` MCQ çiftleri listelenir.
- Özet rapor: tür × branş adet tablosu (Katman 1 hedeflerini izlemek için).

Kullanım: `python3 tools/validate_content.py` (repo kökünden). README'ye bir satır eklenir.

### Görev 8 — Testler
Mevcut 5 test **aynen geçmeli** (gerekirse yalnızca `StudyStore(database: NativeDatabase.memory())` enjeksiyonu eklenir). Yeni test dosyası `app/test/data_layer_test.dart`:
1. **Tohumlama:** boş DB → `initialize()` → 20/20/20/21 satır; `content_version = 2`.
2. **İdempotans:** aynı DB ile ikinci `initialize()` satırları çoğaltmaz.
3. **Sürüm yükseltme:** `content_version` elle `1` yapılınca yeniden tohumlama çalışır; ilerleme tabloları korunur.
4. **Eski veri göçü:** `SharedPreferences.setMockInitialValues` ile 5 eski anahtar doldurulur → `initialize()` sonrası tüm kayıtlar DB'de, bayrak `true`, eski anahtarlar hâlâ mevcut.
5. **Bozuk eski veri:** biri bozuk JSON olan prefs ile göç çökmez, sağlam kayıtlar taşınır.
6. **SQL analitiği:** `widget_test.dart`'taki Dahiliye (%100, ort. 32 sn) / Patoloji (%33, 1D-2Y, ort. 54 sn) senaryosu SQL tarafında da aynı sonucu verir.
7. **Sıfırlama:** `resetAllProgress()` sonrası 5 ilerleme tablosu boş, içerik tabloları dolu.
8. **Kalıcılık:** aynı (dosya tabanlı geçici) DB ile store kapatılıp yeniden açıldığında yanıtlar korunur.

Test ipuçları: DB'yi `tearDown`'da kapat; widget testlerinde DB işlemlerini `tester.runAsync` içinde yap.

### Görev 9 — Performans kontrolü
- Geçici bir test/bench ile 1.500 MCQ + 2.000 kart + 500 D/Y sentetik içerik ve 1.500 MCQ cevabı üret (repoya içerik olarak ekleme; yalnızca test içinde üret).
- Hedefler (host makinede, `NativeDatabase.memory()`):
  - İlk tohumlama < 3 sn
  - Tohumlanmış DB ile `initialize()` < 1 sn
  - `computeBranchPerformances()` < 100 ms
- Ölçülen değerleri PR/commit açıklamasına yaz. Bu bench varsayılan `flutter test` koşusunu 10 sn'den fazla uzatıyorsa `@Tags(['bench'])` ile işaretle.

### Görev 10 — Sürüm, dokümantasyon, APK
- `pubspec.yaml` → `1.2.0+3`; `home_screen.dart` rozeti `v1.2 • Faz 2`.
- `docs/UYGULAMA_PLANI.md` → "Offline-First" maddesini Drift/SQLite olarak güncelle; Faz 2 adımlarını işaretle.
- `README.md` → veri katmanı notu + `validate_content.py` kullanımı.
- `flutter build apk --release --split-per-abi` ile derle; `arm64-v8a` APK boyutunu `v1.0.0-pilot` (17,1 MB) ile kıyasla ve raporla. APK'yı **commit etme / yükleme** — kullanıcı onayı beklenir.

---

## 3. Sabit Kurallar (İhlal Edilemez)
1. UI dosyalarında **yalnızca** `package:material_ui/material_ui.dart`; `package:flutter/material.dart` import edilmez.
2. `flutter analyze` → **0 sorun**; `flutter test` → **tümü yeşil** (her commit öncesi).
3. Mevcut kullanıcı verisi **asla silinmez**; göç kayıpsız ve idempotent.
4. Uygulama **%100 çevrimdışı** kalır; ağ izni / ağ çağrısı eklenmez.
5. Tıbbi sorumluluk reddi ve ÖSYM bağımsızlık metinleri korunur.
6. Marka paleti (`#1A2948`, `#F4F1E6`, `#E6BE8A`) ve logo değişmez.
7. İçerik metinleri (soru/kart/föy) bu adımda **değiştirilmez**; yalnızca taşınır.
8. Push, tag ve release işlemleri kullanıcı onayı olmadan yapılmaz.

---

## 4. Kabul Kriterleri (Definition of Done)
- [ ] `v1.1.0` ayrı commit olarak kapatıldı; Drift işi `feat/drift-v1.2.0` dalında.
- [ ] İçerik ve ilerleme Drift'te; ilerleme için JSON-string-in-prefs kullanımı kaldırıldı (eski anahtarlar yalnızca göç için okunuyor).
- [ ] `v1.1.0` verisi olan bir cihazda güncelleme sonrası tüm cevaplar, kart tekrarları, D/Y süreleri ve okunan föyler görünür.
- [ ] Branş & Alt Konu Karnesi sayıları göç öncesi ve sonrası birebir aynı.
- [ ] `lib/screens/*` davranışı değişmedi (5 sekme, Hap Föyler, filtreler, kısayollar).
- [ ] `tools/validate_content.py` mevcut 81 öğede 0 hatayla geçiyor.
- [ ] `flutter analyze` 0 sorun; `flutter test` mevcut 5 + yeni ≥ 8 test yeşil.
- [ ] Performans hedefleri ölçüldü ve raporlandı.
- [ ] `1.2.0+3` release APK yerelde derlendi, boyut farkı raporlandı.

---

## 5. Önerilen Commit Sırası (`feat/drift-v1.2.0`)
1. `chore: add drift dependencies and codegen config`
2. `feat(data): add TusDatabase schema (content + progress tables)`
3. `feat(data): content manifest and versioned ContentSeeder`
4. `feat(data): one-time LegacyPrefsMigrator from shared_preferences`
5. `feat(data): StudyRepository with SQL branch/subtopic analytics`
6. `refactor(store): StudyStore as facade over StudyRepository`
7. `test(data): seeding, migration, analytics and persistence tests`
8. `chore(tools): validate_content.py content validator`
9. `chore(release): v1.2.0+3, docs update`

---

## 6. Bu Adımdan Sonra (Bilgi Amaçlı — Uygulama)
- **Faz 2 / Adım 3 — Katman 1 içerik üretimi:** TTBT 4 Büyük (Biyokimya, Mikrobiyoloji, Patoloji, Farmakoloji) + Dahiliye → ilk 1.500 MCQ + 2.000 kart; branş başına ayrı JSON dosyaları, her partide `validate_content.py` + hekim gözden geçirmesi.
- **Faz 2 / Adım 4 — Google Play kapalı test** (50–100 intörn/pratisyen, 14 gün).
- `v1.3.0`: eski `shared_preferences` ilerleme anahtarlarının temizlenmesi.
