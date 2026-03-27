# ✅ Görevlerim — Flutter To-Do App

Şık, minimal ve kullanımı kolay bir Flutter yapılacaklar uygulaması. Koyu tema, öncelik sistemi ve sezgisel arayüzüyle günlük görev takibini kolaylaştırır.



## ✨ Özellikler

- 🌙 **Koyu Tema** — Göz yormayan, modern koyu renk paleti
- 🎯 **Öncelik Sistemi** — Her göreve Düşük / Orta / Yüksek öncelik atama
- 📊 **İlerleme Çubuğu** — Tamamlanan görevleri anlık takip et
- 📝 **Not Desteği** — Görevlere açıklama notu ekleyebilme
- 👆 **Kaydırarak Sil** — Sağdan sola kaydırarak hızlıca silme
- 📁 **Tamamlananlar Bölümü** — Biten görevler ayrı bir listede toplanır
- 🧹 **Toplu Temizleme** — Tüm tamamlananları tek seferde sil
- 🕐 **Dinamik Selamlama** — Saate göre Günaydın / İyi öğlenler / İyi akşamlar

---

## 🏗️ Proje Yapısı

```
lib/
├── main.dart                  # Uygulama giriş noktası
├── models/
│   └── todo.dart              # Todo veri modeli & Priority enum
├── providers/
│   └── todo_provider.dart     # State yönetimi (ChangeNotifier)
├── screens/
│   └── home_screen.dart       # Ana ekran
├── theme/
│   └── app_theme.dart         # Renkler ve tema tanımlamaları
└── widgets/
    ├── add_todo_sheet.dart    # Görev ekleme bottom sheet
    └── todo_card.dart         # Görev kartı bileşeni
```

---

## 🚀 Kurulum

### Gereksinimler

- [Flutter SDK](https://flutter.dev/docs/get-started/install) `>=3.0.0`
- Dart `>=3.0.0`

### Adımlar

```bash
# Repoyu klonla
git clone https://github.com/kullanici-adin/todo-app.git
cd todo-app

# Bağımlılıkları yükle
flutter pub get

# Uygulamayı başlat
flutter run
```

---

## 📦 Bağımlılıklar

| Paket | Versiyon | Kullanım |
|-------|----------|----------|
| [provider](https://pub.dev/packages/provider) | ^6.1.2 | State yönetimi |

---

## 🎨 Tasarım Sistemi

| Değişken | Renk | Kullanım |
|----------|------|----------|
| `bg` | `#0F0F14` | Arka plan |
| `surface` | `#1A1A24` | Kart yüzeyleri |
| `accent` | `#E8C547` | Vurgu rengi, FAB, progress |
| `lowPriority` | `#4ECDC4` | Düşük öncelik |
| `mediumPriority` | `#E8C547` | Orta öncelik |
| `highPriority` | `#FF6B6B` | Yüksek öncelik |

---

## 🛠️ Kullanılan Teknolojiler

- **Flutter** — Cross-platform UI framework
- **Provider** — Hafif ve sade state yönetimi
- **Material 3** — Modern tasarım dili

---

## 📄 Lisans

Bu proje [MIT Lisansı](LICENSE) ile lisanslanmıştır.

---

