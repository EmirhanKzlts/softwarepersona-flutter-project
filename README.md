# Bookies APP
Flutter ve Dart kullanılarak geliştirilen, kullanıcıların kitapları keşfedebildiği, arayabildiği ve kişisel kütüphanelerine ekleyebildiği bir mobil uygulamadır.

Uygulama, Gutendex API entegrasyonu sayesinde gerçek kitap verilerine, kapak görsellerine, yazar bilgilerine ve kitap açıklamalarına erişim sağlar.

## Özellikler
- Gutendex API üzerinden 200 kitaba kadar veri çekme
- Kitap adına göre anlık arama ve filtreleme
- Kitap detaylarını görüntüleme
- Kitapları kişisel kütüphaneye ekleme
- Aynı kitabın tekrar eklenmesini engelleme
- Kitap kapaklarını görüntüleme
- Otomatik kayan görsel carousel

## Kullanılan Teknolojiler
- Flutter 3.50.1
- Dart 3.14.0

## Kullanılan Paketler
- cupertino_icons: ^1.0.8
- shared_preferences: ^2.5.6
- http: ^1.6.0
- carousel_slider: ^5.1.2

## Kullanılan API
- Gutendex API

## API Entegrasyonu
Uygulamada ücretsiz ve herkese açık olan Gutendex API kullanılmaktadır. <br>
API adresi: http://gutendex.com/books/ <br>
Uygulama açıldığında API üzerinden kapak görseli bulunan 200 kitaba kadar veri çekilir. Arama ve filtreleme işlemleri, çekilen kitaplar üzerinden uygulama içerisinde gerçekleştirilir.

## Kurulum ve Çalıştırma

### Gereksinimler
- Flutter SDK
- Git
- Android Studio
- Android SDK
- Android Emulator

1. Projeyi klonlayın
```bash
  git clone https://github.com/EmirhanKzlts/softwarepersona-flutter-project.git
```

2. Proje dizinine geçin
```bash
  cd softwarepersona-flutter-project
```

3. Bağımlılıkları yükleyin
```bash
  flutter pub get
```

4. Android Emulator'ü oluşturun <br>
Android Studio üzerinden Device Manager bölümüne giderek bir Android Emulator oluşturun. Mevcut bir emülatörünüz varsa bu adımı atlayabilirsiniz.

5. Kullanılabilir emülatörleri listeleyin
```bash
flutter emulators
```

6. Emülatorü çalıştırın

```bash
flutter emulators --launch <emulator_id>
```

7. Uygulamayı çalıştırın <br>
Emülatör tamamen açıldıktan sonra aşağıdaki komutu çalıştırın.
```bash
flutter run
```

## Önemli Notlar
- Uygulamanın Android Emulator veya fiziksel Android cihaz üzerinde çalıştırılması önerilmektedir.
- Kitap verilerinin ve kapak görsellerinin yüklenebilmesi için internet bağlantısı gereklidir.
- Web ortamında Gutendex API bağlantısında zaman zaman gecikmeler ve bağlantı sorunları yaşanabilmektedir.

## Ekran Görüntüleri

### Giriş Ekranı

<p>
  <img src="screenshots/login.png" alt="Login Page" width="220">
</p>

### Ana Sayfa ve Kitap Arama

<p>
  <img src="screenshots/home.png" alt="Home Screen" width="220">
  <img src="screenshots/search.png" alt="Home Screen - Search" width="220">
</p>

### Kitap Detayı ve Kütüphanem

<p>
  <img src="screenshots/book_details_1.png" alt="Book Details" width="220">
  <img src="screenshots/book_details_2.png" alt="Book Details" width="220">
  <img src="screenshots/my_library.png" alt="My Library" width="220">
</p>
