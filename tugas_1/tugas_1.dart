import 'dart:io';

// |================================
// | Tugas Mobile Programming 2
// | Nama  : Muhammad Rijal
// | NIM   : 23552011138
// |================================

enum Status { active, notActive }

void main() {
  stdout.write('Masukkan Nama: ');
  String? name = stdin.readLineSync();

  stdout.write('Masukkan Umur: ');
  int? age = int.tryParse(stdin.readLineSync() ?? '');

  if (name == null || name.isEmpty || age == null) {
    print('Input tidak valid.');
    return;
  }

  bool isAdult = age >= 18;

  Status status = isAdult ? Status.active : Status.notActive;

  print('\nHalo, $name!');
  print('Anda adalah ${isAdult ? "sudah dewasa" : "belum dewasa"}.');
  print('Status: ${status == Status.active ? "Aktif" : "Tidak Aktif"}');
}
