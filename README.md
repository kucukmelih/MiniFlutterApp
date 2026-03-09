# Mini Katalog Uygulaması (Flutter)

Bu proje, eğitim ve ödev amaçlı hazırlanmış sade bir **Tech Accessories Catalog** uygulamasıdır.
Uygulama Flutter ile geliştirilmiştir ve kullanıcıya görünen arayüz metinleri Türkçedir.

## Özellikler
- Ana sayfa, ürün listesi, ürün detay ve sepet ekranları
- Ağdan banner yükleme
- API'den asenkron ürün çekme
- JSON parse ve `Product` modeli ile veri eşleme
- Ürünleri `GridView` ile kart yapısında listeleme
- Ürün adına göre arama filtresi
- Ürün detayında sepete ekleme
- İlk eklemeden sonra ürün detayında `+ / -` ile adet artırma-azaltma
- Sepette ürün bazlı adet yönetimi (`+ / -`)
- Sepette ürün bazlı silme ve toplu sepet temizleme
- Toplam ürün adedi ve genel toplam gösterimi

## Veri Kaynakları
- Banner: `https://wantapi.com/assets/banner.png`
- Birincil ürün API: `https://wantapi.com/products.php`
- Yedek API 1: `https://fakestoreapi.com/products`
- Yedek API 2: `https://dummyjson.com/products`

## Uygulama Görselleri
### Giriş Ekranı
<img src="giris.png" alt="Giriş Ekranı" width="260"/>

### Ürün Listesi Ekranı
<img src="store.png" alt="Ürün Listesi Ekranı" width="260"/>

### Ürün Detay Ekranı
<img src="prodinfo.png" alt="Ürün Detay Ekranı" width="260"/>

### Sepet Ekranı
<img src="sepet.png" alt="Sepet Ekranı" width="260"/>

## Proje Yapısı
```text
lib/
  main.dart
  models/
    product.dart
  services/
    product_service.dart
    cart_service.dart
  screens/
    home_screen.dart
    product_list_screen.dart
    product_detail_screen.dart
    cart_screen.dart
  widgets/
    product_card.dart
```

## Çalıştırma
```bash
cd /Users/anchovy/Desktop/STAJ/Mobile
flutter pub get
flutter devices
```

### Android emülatör
```bash
flutter emulators --launch Medium_Phone_API_36.0
flutter run -d emulator-5554
```

### macOS
```bash
flutter run -d macos
```

### Chrome
```bash
flutter run -d chrome
```

## Kısa Teknik Not
- Uygulama başlangıcı: `lib/main.dart`
- Veri çekme: `ProductService.fetchProducts()`
- JSON -> model dönüşümü: `Product.fromJson`
- Basit sepet durumu: `CartService` (adet/ürün bazlı)
- Sayfa geçişleri: `Navigator` ve `MaterialPageRoute`

## Test ve Kontrol
```bash
flutter analyze
flutter test
```

Bu proje gerçek ödeme veya kullanıcı hesabı içermez; eğitim amaçlı mini katalog simülasyonudur.
