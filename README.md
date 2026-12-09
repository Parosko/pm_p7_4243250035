# Planner Tugas Kuliah (Tugas Rutin 7)

Aplikasi pencatat tugas kuliah berbasis Flutter yang menerapkan pemisahan *ephemeral state* (`setState`) dan *app state* (`Provider` / `ChangeNotifier`) dengan navigasi `go_router`.

## a. Identitas

- **Nama**: `Farizky Aulia Lubis`
- **NIM**: `4243250035`
- **Mata Kuliah**: Pemrograman Mobile 
- **Program Studi**: Ilmu Komputer

## b. Tangkapan Layar Aplikasi
| Halaman Daftar Tugas | Form Tambah Tugas | Halaman Statistik |
| :---: | :---: | :---: |
| ![Daftar Tugas](docs/daftar_tugas.png) | ![Form Tugas](docs/form_tugas.png) | ![Statistik](docs/statistik.png) |

## c. Diagram Letak State dan Alasannya

```mermaid
flowchart TD
    Root["ChangeNotifierProvider&lt;TaskProvider&gt;\n(App State: daftar tugas, statistik)"] --> Router["go_router (appRouter)"]
    Router --> Shell["_KerangkaNavigasi\n(Selector: badge jumlah tugas aktif)"]
    Shell --> Daftar["DaftarTugasPage\n(setState: _filterAktif)"]
    Shell --> Stat["StatistikPage\n(watch: total, selesai, persentase)"]
    Router --> Form["FormTugasPage\n(setState: _tenggat &amp; TextEditingController)"]
```

| State | Lokasi | Jenis | Alasan |
| :--- | :--- | :--- | :--- |
| Daftar tugas, status selesai, metrik statistik | `TaskProvider` (`main.dart`) | **App state** (`Provider`) | Dibutuhkan lintas halaman (Daftar, Form, Statistik, dan Badge navigasi) agar tidak terjadi *prop drilling*. |
| Pilihan filter (`Semua`/`Aktif`/`Selesai`) | `DaftarTugasPage` | **Ephemeral state** (`setState`) | Hanya memengaruhi tampilan daftar pada halaman tersebut dan tidak perlu diketahui halaman lain. |
| Input teks & pilihan tanggal sementara | `FormTugasPage` | **Ephemeral state** (`setState` + controller) | Hanya dipakai selama pengisian form sebelum dikirim ke `TaskProvider`. |

## d. Penjelasan Lifecycle dan Pemilihan State Management

Pada aplikasi Planner Tugas Kuliah ini, pengelolaan lifecycle `StatefulWidget` diterapkan terutama pada `FormTugasPage` melalui method `initState()` dan `dispose()`. Di dalam `initState()`, objek `TextEditingController` untuk input judul tugas dan mata kuliah dibuat satu kali saat State pertama kali terbentuk. Inisialisasi tidak dilakukan di dalam `build()` agar controller tidak dibuat ulang setiap kali widget di-render ulang. Selanjutnya, di dalam `dispose()`, kedua controller tersebut dibersihkan menggunakan method `.dispose()` sebelum `super.dispose()`. Langkah ini wajib dilakukan untuk mencegah *memory leak* ketika pengguna meninggalkan halaman form. Selain itu, saat memilih tanggal tenggat menggunakan `showDatePicker` yang bersifat asinkron, dilakukan pengecekan `if (!mounted) return;` sebelum memanggil `setState()` agar tidak terjadi error jika widget sudah ditutup.

Untuk manajemen state bersama (*app state*), saya memilih **Provider** (`ChangeNotifier`) dibandingkan `setState` maupun `Cubit`. Pendekatan `setState` dengan *lifting state up* tidak efisien untuk aplikasi multi-halaman berbasis `go_router` karena menimbulkan *prop drilling* dan membangun ulang seluruh cabang widget. Dibandingkan `Cubit` yang membutuhkan lebih banyak *boilerplate* dan kelas state immutable terpisah, `Provider` lebih ringkas, mudah dipahami, serta sudah sangat memadai untuk skala aplikasi pencatat tugas. Dengan memisahkan `TaskProvider` dari widget UI dan memakai `context.watch`, `context.read`, serta `Selector` untuk badge navigasi, kode tetap bersih, terstruktur, dan mudah diuji lewat unit test.

## e. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, AI digunakan sebagai asisten untuk membantu merancang struktur kode, membuat unit test `TaskProvider`, serta menyusun kerangka dokumentasi `README.md`. Seluruh kode telah dipelajari, diuji dengan `flutter analyze` dan `flutter test`, serta di-commit secara mandiri oleh penulis.

## Menjalankan Aplikasi & Pengujian

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
