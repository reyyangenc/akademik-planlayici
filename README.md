# 📚 Akademik Planlayıcı

Öğrencilerin derslerini, ödev/sınav/proje görevlerini ve okul etkinliklerini tek bir yerden takip edebildiği **Flutter** mobil uygulaması.

Uygulamada dört farklı veri saklama yöntemini, her birini en uygun olduğu iş için kullandım: **Firebase Firestore**, **SQLite**, **Supabase Storage** ve **SharedPreferences**.

## 📱 Ekran Görüntüleri

<p float="left">
  <img src="screenshots/ana-ekran.png" width="200"/>
  <img src="screenshots/dersler.png" width="200"/>
  <img src="screenshots/gorevler.png" width="200"/>
  <img src="screenshots/koyu-tema.png" width="200"/>
</p>

## ✨ Özellikler

- **Ana ekran özeti:** Toplam ders, görev ve tamamlanan görev sayıları canlı olarak güncellenir.
- **Yaklaşan hatırlatmalar:** Etkinlik ve hatırlatıcılar tarih ve saatleriyle listelenir.
- **Dersler ve ders programı:** Ders listesi; öğretmen, gün, saat ve kredi bilgisi ile otomatik oluşturulan haftalık program tablosu.
- **Ders detayı:** Her dersin bilgilerini gösteren ayrı bir sayfa.
- **Görev takibi:** Ödev, sınav ve proje türünde görevler, teslim tarihleriyle birlikte. Göreve dokunarak tamamlandı veya tamamlanmadı olarak işaretlenebilir.
- **Açık/koyu tema:** Seçilen tema cihazda saklanır ve uygulama yeniden açıldığında korunur.
- **Profil menüsü:** Yan menüde (Drawer) profil fotoğrafı ve kullanıcı bilgileri gösterilir.

## 🗄️ Veri Mimarisi

```mermaid
flowchart LR
    App[Flutter Uygulaması]
    App -->|Dersler, görevler, hatırlatıcılar<br/>gerçek zamanlı| FS[(Firebase Firestore)]
    App -->|Profil bilgileri<br/>yerel| SQL[(SQLite)]
    App -->|Profil fotoğrafı ve görseller| SB[(Supabase Storage)]
    App -->|Tema tercihi| SP[(SharedPreferences)]
```

| Teknoloji | Ne için kullandım | Neden |
|---|---|---|
| **Firebase Firestore** | Dersler, görevler ve hatırlatıcılar | Bulutta tutulur; `StreamBuilder` ile veri değiştikçe ekran anında güncellenir |
| **SQLite** (`sqflite`) | Kullanıcı profil bilgileri | Sık değişmeyen veriler internete gerek kalmadan cihazdan okunur |
| **Supabase Storage** | Profil fotoğrafı ve görseller | Dosya depolama için public URL üzerinden erişim |
| **SharedPreferences** | Açık/koyu tema tercihi | Tek bir ayar için en hafif çözüm |

### Firestore koleksiyonları

**`dersler`**

| Alan | Tür |
|---|---|
| `ad` | String |
| `ogretmen` | String |
| `kredi` | int |
| `gun` | String |
| `saat` | String |

**`gorevler`**

| Alan | Tür | Açıklama |
|---|---|---|
| `dersId` | String | İlgili ders |
| `baslik` | String | |
| `aciklama` | String | |
| `teslimTarihi` | String (ISO 8601) | |
| `tur` | String | `odev`, `sinav` veya `proje` |
| `tamamlandi` | bool | |

**`hatirlaticilar`**

| Alan | Tür | Açıklama |
|---|---|---|
| `baslik` | String | |
| `aciklama` | String | |
| `tarih` | String | |
| `saat` | String | |
| `tur` | String | Örneğin `etkinlik` |

### SQLite tablosu

**`kullanici`** (`akademikPlanlayici.db`)

```sql
CREATE TABLE kullanici(
  id INTEGER PRIMARY KEY,
  adSoyad TEXT,
  email TEXT,
  fotoUrl TEXT
);
```

## 🏗️ Proje Yapısı

```
lib/
├── main.dart                     # Uygulama girişi, tema yönetimi, rotalar
├── firebase_options.dart
├── ekranlar/                     # Ana ekran, dersler, ders detayı, görevler
├── modeller/                     # DersModel, GorevModel, HatirlaticiModel
├── servisler/                    # Firebase, SQLite, Supabase, SharedPreferences servisleri
└── widgetlar/global/             # Ortak AppBar ve Drawer
```

Veritabanı işlemleri `servisler/` katmanında toplandı; ekranlar veriye doğrudan değil, bu servisler üzerinden erişiyor. Modellerdeki `toMap()` ve `fromMap()` metotları, Firestore verisini Dart nesnelerine dönüştürüyor.

## 🛠️ Teknolojiler

Flutter · Dart · Firebase Firestore · SQLite (sqflite) · Supabase Storage · SharedPreferences · Material 3

## 🚀 Kurulum

```bash
git clone https://github.com/reyyangenc/akademik-planlayici.git
cd akademik-planlayici
flutter pub get
flutter run
```

> Uygulamayı kendi ortamınızda çalıştırmak için kendi Firebase projenizi oluşturup `flutterfire configure` komutuyla `firebase_options.dart` dosyasını üretmeniz gerekir.

## 👩‍💻 Geliştirici

**Reyyan Genç**, Bilgisayar Mühendisliği öğrencisi
