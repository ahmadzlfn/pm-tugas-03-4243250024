import 'dart:io';

typedef MataKuliah = ({String nama, int sks, String nilai});

const int sksMin = 1;
const int sksMaks = 6;

const int bobotMinimalLulus = 2;

void main() {
  final data = <MataKuliah>[];

  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.');

  while (true) {
    final nama = bacaBaris('Nama MK : ');
    if (nama.isEmpty) break;

    try {
      final sks = validasiSks(bacaBaris('SKS     : '));
      final nilai = validasiNilai(bacaBaris('Nilai   : '));
      data.add((nama: nama, sks: sks, nilai: nilai));
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}');
    }
    print('');
  }

  if (data.isEmpty) {
    print('Tidak ada data mata kuliah yang valid. Program selesai.');
    return;
  }

  final jawab = bacaBaris('\nUrutkan dari nilai tertinggi? (y/n): ');
  cetakKhs(data, urutkan: jawab.toLowerCase() == 'y');
}

String bacaBaris(String label) {
  stdout.write(label);
  return (stdin.readLineSync() ?? '').trim();
}

int validasiSks(String teks) {
  final sks = int.tryParse(teks);
  if (sks == null || sks < sksMin || sks > sksMaks) {
    throw FormatException(
      'SKS harus berupa angka bulat $sksMin-$sksMaks, bukan "$teks".',
    );
  }
  return sks;
}

String validasiNilai(String teks) {
  final huruf = teks.toUpperCase();
  const valid = {'A', 'B', 'C', 'D', 'E'};
  if (!valid.contains(huruf)) {
    throw FormatException('Nilai harus A, B, C, D, atau E, bukan "$teks".');
  }
  return huruf;
}

int bobot(String huruf) => switch (huruf) {
      'A' => 4,
      'B' => 3,
      'C' => 2,
      'D' => 1,
      'E' => 0,
      _ => throw FormatException('Nilai huruf tidak dikenal: "$huruf".'),
    };

int totalSks(List<MataKuliah> data) =>
    data.fold<int>(0, (jumlah, mk) => jumlah + mk.sks);

double hitungIp(List<MataKuliah> data) {
  final sks = totalSks(data);
  if (sks == 0) return 0;

  final totalMutu = data.fold<int>(
    0,
    (jumlah, mk) => jumlah + mk.sks * bobot(mk.nilai),
  );
  return totalMutu / sks;
}

String predikat(double ip) {
  final nilai = (ip * 100).round() / 100;
  return switch (nilai) {
    >= 3.76 => 'Dengan Pujian',
    >= 3.51 => 'Sangat Memuaskan',
    >= 2.76 => 'Memuaskan',
    >= 2.00 => 'Cukup',
    _ => 'Kurang',
  };
}

List<String> perluDiperbaiki(List<MataKuliah> data) => data
    .where((mk) => bobot(mk.nilai) < bobotMinimalLulus)
    .map((mk) => mk.nama)
    .toList();

void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final tampil = List<MataKuliah>.of(data);

  if (urutkan) {
    tampil.sort((a, b) {
      final selisih = bobot(b.nilai).compareTo(bobot(a.nilai));
      return selisih != 0 ? selisih : a.nama.compareTo(b.nama);
    });
  }

  const garis = '--------------------------------------------';
  print(
    '\n${'Mata Kuliah'.padRight(30)}${'SKS'.padLeft(4)}${'Nilai'.padLeft(8)}',
  );
  print(garis);
  for (final mk in tampil) {
    print(
      '${mk.nama.padRight(30)}${mk.sks.toString().padLeft(4)}'
      '${mk.nilai.padLeft(8)}',
    );
  }
  print(garis);

  final ip = hitungIp(data);
  print('Total SKS : ${totalSks(data)}');
  print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');

  final perbaiki = perluDiperbaiki(data);
  if (perbaiki.isNotEmpty) {
    print('Perlu diperbaiki: ${perbaiki.join(', ')}');
  }
}
