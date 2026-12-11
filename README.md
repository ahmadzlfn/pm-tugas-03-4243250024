# Tugas Rutin 3 — Kalkulator IP Semester (Console)

Mata Kuliah: Pemrograman Mobile · Pertemuan 3 — Control Flow, Functions, Closures, dan Error Handling di Dart

## Identitas

| Keterangan     | Isi                          |
| -------------- | ---------------------------- |
| Nama           | Ahmad Zulfan Hafiz Harahap   |
| NIM            | 4243250024                   |
| Kelas          | PSIK24D                      |
| Program Studi  | Ilmu Komputer                |

## Deskripsi Singkat

Program console Dart untuk menghitung Indeks Prestasi (IP) satu semester. Pengguna memasukkan nama mata kuliah, SKS, dan nilai huruf berulang kali sampai nama dikosongkan. Program kemudian mencetak Kartu Hasil Studi (KHS), total SKS, IP beserta predikatnya, dan daftar mata kuliah yang perlu diperbaiki (bobot < 2). KHS dapat diurutkan dari nilai tertinggi.

Skala bobot: A = 4, B = 3, C = 2, D = 1, E = 0.

## Tangkapan Layar

Satu sesi program yang memuat minimal satu input salah (misalnya SKS "tiga").

![Tangkapan layar sesi program](screenshots/sesi.png)

> [![alt text](<screenshots/Screenshot 2026-12-11 125911.png>)]

## Penjelasan Higher-Order Function dan Error Handling

Higher-order function dipakai di tiga tempat. Fungsi `totalSks` dan `hitungIp` memakai `fold` untuk mengakumulasi total SKS serta total mutu (SKS × bobot), sehingga IP diperoleh dari Σ(SKS × bobot) ÷ Σ SKS tanpa perulangan manual. Fungsi `perluDiperbaiki` memakai `where` untuk menyaring mata kuliah dengan bobot di bawah 2, lalu `map` untuk mengambil namanya. Fungsi `cetakKhs` memakai `sort` dengan fungsi pembanding anonim agar KHS terurut dari nilai tertinggi saat parameter bernama `urutkan` bernilai true.

Error handling diterapkan dengan memisahkan pelemparan dan penangkapan. Fungsi `validasiSks`, `validasiNilai`, dan `bobot` melempar `FormatException` ketika input tidak valid. Pengecualian itu ditangkap di satu tempat, yaitu blok `try`/`on FormatException catch` pada fungsi `main`, yang menampilkan pesan "Data diabaikan" lalu melanjutkan perulangan input. Dengan begitu, input salah tidak menghentikan program dan setiap fungsi tetap pendek serta fokus pada satu tugas.

## Pernyataan Penggunaan AI

sebagian Kerangka kode program dan README ini dibuat dengan bantuan AI (Claude, Anthropic).