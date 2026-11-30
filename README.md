# My Bio & Portfolio App — Dion Nalendra

Source Flutter untuk proyek akhir **My Bio & Portfolio App**.

## Struktur sumber

- `lib/main.dart` — source aplikasi Flutter.
- `assets/images/profile.jpg.base64` — foto profil formal yang akan dipakai aplikasi (JPEG tersimpan sebagai Base64).
- `scripts/prepare_flutter_assets.py` — menyiapkan file JPEG dan mendaftarkannya sebagai Flutter asset.
- `.github/workflows/build-apk.yml` — workflow GitHub Actions untuk build APK dan publikasi GitHub Release.
- `build_apk.sh` — script build lokal untuk Linux/macOS dengan Flutter, Android SDK, dan Python 3.

Repository ini menyimpan source aplikasi dan membuat proyek Flutter Android sementara di folder `build_app/` saat proses build.

## Build APK otomatis melalui GitHub Actions

Setiap push ke branch `main` yang mengubah source aplikasi, asset, atau konfigurasi build akan menjalankan workflow **Build Android APK**. APK tersedia sebagai artifact Actions selama 14 hari.

### Membuat GitHub Release

Workflow juga mendukung publikasi APK sebagai asset GitHub Release:

1. Buka tab **Actions** di repository.
2. Pilih workflow **Build Android APK**.
3. Tekan **Run workflow**.
4. Masukkan versi release, misalnya `v1.0.1`, dan biarkan **publish_release** aktif.
5. Jalankan workflow. Setelah build sukses, APK akan muncul di halaman **Releases** sebagai `app-release.apk`.

Commit ke `main` yang pesan commit-nya memuat `[release]` juga akan memublikasikan release `v1.0.0` secara otomatis. Untuk release berikutnya, lebih aman gunakan **Run workflow** dan naikkan nomor versi.

## Build lokal di Linux/macOS

Pastikan Flutter SDK, Android SDK, Java 17, dan Python 3 sudah terpasang serta lisensi Android SDK sudah diterima. Dari direktori repository jalankan:

```bash
./build_apk.sh
```

Hasil build:

```text
build_app/build/app/outputs/flutter-apk/app-release.apk
```

## Catatan

- Release APK ditujukan untuk instalasi dan pengujian langsung, belum dikonfigurasi dengan kunci signing pribadi untuk publikasi Google Play Store.
- Foto profil disimpan sebagai asset lokal, sehingga tidak memerlukan layanan gambar eksternal atau koneksi internet untuk menampilkannya.
- Periksa kembali informasi kontak dan konten personal sebelum mengubah visibilitas repository menjadi Public. Ikuti ketentuan visibilitas dari dosen saat pengumpulan.
