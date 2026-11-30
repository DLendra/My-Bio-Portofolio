# My Bio & Portfolio App — Dion Nalendra

Source Flutter untuk proyek akhir **My Bio & Portfolio App**.

## Isi proyek

- `lib/main.dart` — source aplikasi Flutter.
- `.github/workflows/build-apk.yml` — workflow GitHub Actions untuk membangun APK Android.
- `build_apk.sh` — script build lokal untuk Linux/macOS dengan Flutter dan Android SDK yang sudah terpasang.

## Build APK secara otomatis melalui GitHub Actions

1. Buat repository GitHub baru. Sesuaikan visibilitas repository dengan ketentuan tugas (instruksi tugas meminta repository Public).
2. Ekstrak ZIP ini, lalu unggah **isi folder** ke repository, termasuk folder `.github/workflows` dan `lib`.
3. Pastikan branch utama bernama `main`, lalu buka tab **Actions** di repository.
4. Pilih workflow **Build Android APK**. Workflow juga berjalan otomatis setiap ada push ke branch `main`.
5. Setelah proses selesai dengan status sukses, buka hasil run workflow tersebut.
6. Pada bagian **Artifacts**, unduh `my-bio-portfolio-apk` lalu ekstrak ZIP hasil unduhan.
7. File aplikasi ada di dalamnya dengan nama `app-release.apk`.

## Build lokal di Linux

Pastikan Flutter SDK, Android SDK, dan Java 17 sudah terpasang serta diterima lisensinya. Dari direktori proyek jalankan:

```bash
./build_apk.sh
```

Hasil build:

```text
build_app/build/app/outputs/flutter-apk/app-release.apk
```

## Catatan

- Build release dari workflow ini ditujukan untuk instalasi dan pengujian langsung. Belum dikonfigurasi dengan kunci signing pribadi untuk publikasi ke Google Play Store.
- Aplikasi memakai avatar inisial dari layanan gambar daring; saat perangkat tidak memiliki internet, aplikasi menampilkan fallback inisial `DN`.
- Periksa kembali informasi kontak dan konten personal sebelum repository dibuat Public.
