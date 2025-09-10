import 'dart:io';

class Laundry {
  int cuciSetrika;
  int cuci;
  int setrika;

  Laundry(this.cuciSetrika, this.cuci, this.setrika);

  int hitungTotal() {
    return (cuciSetrika * 6000) + (cuci * 4000) + (setrika * 3000);
  }

  double hitungDiskon() {
    int total = hitungTotal();
    if (total >= 100000) return 0.10;
    if (total >= 50000) return 0.05;
    return 0;
  }

  void tampilkanNota() {
    int total = hitungTotal();
    double diskonRate = hitungDiskon();
    double bayar = total - (total * diskonRate);

    print("\n=== Nota Laundry (OOP) ===");
    print("Cuci + Setrika : $cuciSetrika kg");
    print("Cuci           : $cuci kg");
    print("Setrika        : $setrika kg");
    print("Total Sebelum Diskon: Rp$total");
    print("Diskon: ${(diskonRate * 100).toStringAsFixed(0)}%");
    print("Total Bayar: Rp$bayar");
  }
}

void main() {
  print("=== Mini Laundry (OOP) ===");

  stdout.write("Masukkan berat (kg) untuk Paket Cuci + Setrika: ");
  int cuciSetrika = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan berat (kg) untuk Paket Cuci: ");
  int cuci = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan berat (kg) untuk Paket Setrika: ");
  int setrika = int.parse(stdin.readLineSync()!);

  Laundry laundry = Laundry(cuciSetrika, cuci, setrika);
  laundry.tampilkanNota();
}
