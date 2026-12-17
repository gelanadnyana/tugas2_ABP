# GeoWeather – Tugas 2 TI253304

Aplikasi Flutter untuk menampilkan cuaca berdasarkan lokasi GPS pengguna.

## Teknologi
- Flutter dan Dart
- Open-Meteo Forecast API (tanpa API key)
- `http` untuk HTTP request
- `geolocator` untuk mengambil lokasi GPS
- Arsitektur View → ViewModel → Repository → Service → API/device

## Kondisi awal dan perubahan
Project ini merupakan contoh project baru untuk Tugas 2. Fitur utama yang dibuat adalah pengambilan koordinat GPS, pemanggilan API cuaca berdasarkan koordinat tersebut, dan tampilan data cuaca.

## Cara menjalankan
1. Install Flutter SDK dan Android Studio.
2. Buat project Flutter atau gunakan folder project ini.
3. Jalankan `flutter pub get`.
4. Jalankan `flutter run` pada perangkat/emulator.
5. Aktifkan GPS dan izinkan aplikasi mengakses lokasi.

## Perintah pengujian
- `flutter analyze`
- `flutter test`

## API
Open-Meteo Forecast API: https://api.open-meteo.com/v1/forecast

Parameter:
- `latitude`: lintang dari GPS
- `longitude`: bujur dari GPS
- `current`: variabel cuaca saat ini
- `timezone=auto`: zona waktu otomatis

Contoh request:
`https://api.open-meteo.com/v1/forecast?latitude=-8.65&longitude=115.21&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m&timezone=auto`

API publik ini tidak memerlukan API key. Periksa dokumentasi resmi untuk ketentuan penggunaan dan batas layanan terbaru:
https://open-meteo.com/en/docs

## Izin Android
Tambahkan permission berikut ke `android/app/src/main/AndroidManifest.xml`, di dalam tag `<manifest>` dan sebelum `<application>`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.INTERNET"/>
```

## Izin iOS
Tambahkan ke `ios/Runner/Info.plist`, sebelum tag penutup `</dict>`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Lokasi digunakan untuk menampilkan informasi cuaca di sekitar Anda.</string>
```

## Alur jika izin ditolak
Aplikasi menampilkan pesan yang menjelaskan bahwa izin lokasi dibutuhkan dan menyediakan tombol Coba Lagi. Jika izin ditolak permanen, pengguna diarahkan untuk mengaktifkan izin melalui Pengaturan aplikasi.

## Catatan
- Jangan memasukkan API key karena Open-Meteo endpoint yang digunakan tidak memerlukannya.
- Uji di perangkat fisik dengan GPS aktif untuk hasil terbaik.
- Lampirkan screenshot aplikasi, loading, dan skenario izin ditolak pada laporan tugas.
