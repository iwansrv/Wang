# Blueprint: Aplikasi Kalkulator Modern

## Ikhtisar

Membuat aplikasi kalkulator canggih lintas platform (seluler dan web) menggunakan Flutter. Aplikasi ini akan memiliki antarmuka pengguna yang bersih, modern, dan intuitif yang terinspirasi oleh perpaduan antara filosofi desain Apple (minimalis, font yang jelas, penekanan pada pengalaman pengguna) dan Linux modern (efisiensi, fungsionalitas, dan estetika yang ramping).

## Fitur Fungsional

1.  **Operasi Dasar**: Penjumlahan, pengurangan, perkalian, pembagian.
2.  **Operasi Lanjutan**:
    *   Fungsi trigonometri (sin, cos, tan).
    *   Logaritma (log).
    *   Akar kuadrat (sqrt).
    *   Tanda kurung untuk pengelompokan ekspresi.
3.  **Fungsi Utilitas**:
    *   **C**: Hapus semua input saat ini.
    *   **⌫**: Hapus karakter terakhir (backspace).
    *   **%**: Persentase.
    *   **+/-**: Mengubah tanda angka saat ini.
4.  **Evaluasi Ekspresi**: Tombol "=" untuk menghitung hasil dari ekspresi yang dimasukkan.

## Desain & Antarmuka Pengguna (UI)

1.  **Tema**: Tema gelap (dark mode) secara default untuk tampilan yang ramping dan profesional, yang nyaman di mata.
2.  **Tata Letak**:
    *   Tata letak berbasis grid yang responsif yang beradaptasi dengan baik di berbagai ukuran layar (ponsel dan web).
    *   Area tampilan di bagian atas untuk menunjukkan ekspresi saat ini dan hasil perhitungan. Teks akan rata kanan.
3.  **Tipografi**:
    *   Menggunakan paket `google_fonts` untuk font yang bersih dan modern (misalnya, 'Roboto' atau 'Lato') untuk keterbacaan yang sangat baik.
    *   Ukuran font yang berbeda untuk area tampilan dan tombol untuk menciptakan hierarki visual.
4.  **Palet Warna**:
    *   **Latar Belakang**: Abu-abu tua/hitam pekat.
    *   **Tombol Angka**: Abu-abu muda.
    *   **Tombol Operator (Dasar & Lanjutan)**: Warna aksen utama (misalnya, oranye atau biru cerah) untuk membedakannya.
    *   **Tombol Utilitas**: Warna aksen sekunder (misalnya, abu-abu muda) untuk konsistensi.
5.  **Gaya Tombol**:
    *   Bentuk tombol lingkaran atau persegi panjang yang sangat bulat agar sesuai dengan estetika modern.
    *   Efek riak halus pada penekanan tombol untuk umpan balik visual instan.
6.  **Ikonografi**: Menggunakan ikon yang jelas dan dapat dikenali secara universal untuk fungsi seperti backspace.

## Rencana Implementasi Saat Ini

1.  **Tambahkan Dependensi**: Tambahkan `google_fonts` untuk tipografi kustom dan `math_expressions` untuk menangani evaluasi ekspresi matematika yang kompleks dengan aman.
2.  **Struktur Aplikasi**: Ganti kode boilerplate di `lib/main.dart` dengan struktur aplikasi kalkulator, termasuk `HomePage` utama.
3.  **Bangun UI**:
    *   Implementasikan area tampilan di bagian atas.
    *   Buat widget `CalculatorButton` kustom yang dapat digunakan kembali untuk konsistensi dan pemeliharaan yang mudah.
    *   Susun tombol dalam tata letak grid.
4.  **Terapkan Logika**:
    *   Kembangkan fungsi `buttonPressed` untuk menangani semua input tombol.
    *   Gunakan `math_expressions` untuk mengurai dan mengevaluasi string ekspresi saat tombol "=" ditekan.
    *   Terapkan logika untuk fungsi utilitas seperti 'C' dan '⌫'.
5.  **Gaya & Poles**: Terapkan skema warna, font, dan penspasian yang ditentukan untuk mencapai estetika modern yang diinginkan.
