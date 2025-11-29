# Blueprint: Aplikasi Kalkulator Flutter

Ini adalah dokumen hidup yang menguraikan arsitektur, fitur, dan keputusan desain untuk aplikasi Kalkulator Flutter yang dibuat dengan bantuan AI.

## 1. Ikhtisar Proyek

**Tujuan:** Membuat aplikasi kalkulator yang fungsional, modern, dan dibuat dengan baik untuk Android, iOS, dan Web menggunakan Flutter. Aplikasi ini akan menampilkan arsitektur yang bersih, UI yang responsif, dan praktik kode modern.

**Tumpukan Teknologi:**
- **Framework:** Flutter
- **Bahasa:** Dart
- **Manajemen State:** Provider
- **Dependensi Utama:**
  - `google_fonts`: Untuk tipografi kustom.
  - `provider`: Untuk manajemen state tema.
  - `math_expressions`: Untuk mengevaluasi ekspresi matematika string.

## 2. Arsitektur Aplikasi

Aplikasi ini mengikuti arsitektur berlapis untuk memastikan pemisahan masalah yang jelas, testabilitas, dan skalabilitas.

- `lib/`
  - `main.dart`: Titik masuk aplikasi, inisialisasi, dan konfigurasi tema.
  - `logic/`
    - `calculator_logic.dart`: **(Otak)** Kelas `Calculator` inti yang menangani semua logika bisnis, perhitungan, dan manajemen state internal. Sepenuhnya terpisah dari UI.
  - `providers/`
    - `theme_provider.dart`: Mengelola state tema aplikasi (terang, gelap, sistem) menggunakan `ChangeNotifier`.
  - `ui/`
    - `calculator_home_page.dart`: Halaman utama UI, hanya bertanggung jawab untuk menampilkan state dari `Calculator` dan meneruskan input pengguna.
    - `widgets/`
      - `calculator_button.dart`: Widget tombol yang dapat digunakan kembali dan dapat disesuaikan untuk keypad kalkulator.

## 3. Fitur & Fungsionalitas

### Fungsionalitas Inti

- [x] **Operasi Aritmatika Dasar**: Penambahan (`+`), Pengurangan (`-`), Perkalian (`×`), Pembagian (`÷`).
- [x] **Tombol Angka**: Input angka dari 0 hingga 9.
- [x] **Input Desimal**: Tombol titik (`.`) untuk angka desimal.
- [x] **Tombol Hapus (Clear - 'C')**: Mengatur ulang ekspresi dan hasil saat ini ke keadaan awal.
- [x] **Tombol Sama Dengan ('=')**: Mengevaluasi ekspresi matematika saat ini dan menampilkan hasilnya.
- [x] **Tampilan Ganda**: Menampilkan ekspresi yang sedang diketik dan hasil perhitungan secara bersamaan.
- [x] **Penanganan Operator Berurutan**: Mengganti operator sebelumnya jika yang baru dimasukkan (misalnya, `5 * - + 3` menjadi `5 + 3`).

### Fungsionalitas Lanjutan

- [x] **Perhitungan Persentase ('%')**: Mengubah angka saat ini menjadi nilai persennya (membaginya dengan 100).
- [x] **Pembalikan Tanda ('+/-')**: Mengubah tanda angka yang sedang dimasukkan.
- [x] **Backspace ('⌫')**: Menghapus karakter terakhir dari ekspresi.

## 4. Desain & Pengalaman Pengguna (UI/UX)

### Tema & Gaya

- [x] **Tema Dinamis**: Dukungan penuh untuk mode Terang dan Gelap, ditambah opsi untuk sinkronisasi dengan tema sistem.
- [x] **Kontrol Tema**: Tombol di `AppBar` memungkinkan pengguna untuk beralih mode tema dengan mudah.
- [x] **Palet Warna Modern (Material 3)**: Menggunakan `ColorScheme.fromSeed` untuk menghasilkan palet warna yang harmonis untuk mode terang dan gelap, dengan warna dasar `Colors.blueAccent`.
- [x] **Tipografi Kustom**: Memanfaatkan `google_fonts`:
  - **Orbitron**: Digunakan untuk teks tampilan hasil yang besar, memberikan nuansa digital seperti kalkulator.
  - **Roboto Mono**: Digunakan untuk tombol dan ekspresi, memastikan keterbacaan dan tampilan dengan lebar tetap.

### Tata Letak & Komponen

- [x] **Tata Letak Responsif**: Menggunakan `Expanded` dan `FittedBox` untuk memastikan kalkulator beradaptasi dengan baik pada berbagai ukuran layar.
- [x] **Tombol Berkode Warna**: Tombol dibedakan secara visual berdasarkan fungsinya:
  - **Operator (`+`, `-`, `×`, `÷`, `=`)**: Warna primer tema.
  - **Fungsi Khusus (`C`)**: Warna sekunder tema.
  - **Angka & Lainnya**: Warna `surfaceContainerHighest` yang netral.
- [x] **Tampilan Hasil yang Jelas**: Tampilan dibagi menjadi dua bagian: ekspresi yang lebih kecil di atas dan hasil akhir yang besar dan tebal di bawah untuk keterbacaan yang optimal.

## 5. Rencana Perubahan Saat Ini (Selesai)

**Tujuan:** Memperbaiki pengawasan kecil di UI di mana tombol '√' salah ditampilkan alih-alih tombol backspace '⌫'.

**Langkah-langkah:**

1.  **[SELESAI] Modifikasi `lib/ui/calculator_home_page.dart`**: Mengidentifikasi `CalculatorButton` dengan teks '√'.
2.  **[SELESAI] Ganti Teks/Ikon**: Mengubah properti `text` dari widget tersebut dari `'√'` menjadi `'⌫'`.
3.  **[SELESAI] Verifikasi Fungsionalitas**: Memastikan bahwa menekan tombol baru memicu fungsi `_backspace` yang sudah ada di `calculator_logic.dart`.
4.  **[SELESAI] Perbarui Blueprint**: Memperbarui dokumen ini untuk mencerminkan bahwa fitur backspace sekarang dapat diakses melalui UI.
