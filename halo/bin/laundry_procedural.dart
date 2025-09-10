import 'dart:io';

void main() {
  print("=== Mini Laundry (Procedural) ===");

  stdout.write("Masukkan berat (kg) untuk Paket Cuci + Setrika: ");
  int cuciSetrika = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan berat (kg) untuk Paket Cuci: ");
  int cuci = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan berat (kg) untuk Paket Setrika: ");
  int setrika = int.parse(stdin.readLineSync()!);

  int total = (cuciSetrika * 6000) + (cuci * 4000) + (setrika * 3000);

  double diskon = 0;
  if (total >= 100000) {
    diskon = 0.10;
  } else if (total >= 50000) {
    diskon = 0.05;
  }

  double bayar = total - (total * diskon);

  print("\n=== Nota Laundry ===");
  print("Cuci + Setrika : $cuciSetrika kg x 6000");
  print("Cuci           : $cuci kg x 4000");
  print("Setrika        : $setrika kg x 3000");
  print("Total Sebelum Diskon: Rp$total");
  print("Diskon: ${diskon * 100}%");
  print("Total Bayar: Rp$bayar");
}
