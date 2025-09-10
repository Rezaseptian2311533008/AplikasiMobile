void main() {
  print("=== LIST ===");
  List<String> fruits = ['Apel', 'Alpukat', 'Nanas', 'Mangga', 'Pisang'];
  print("List Buah Awal: $fruits");

  fruits.add('Jeruk');
  fruits.insert(2, 'Semangka');
  fruits.remove('Apel');
  fruits.removeAt(0);
  fruits[1] = 'Durian';
  print("List Buah Setelah Manipulasi: $fruits");
  print("Jumlah buah dalam list: ${fruits.length}");

  print("\n=== SET ===");
  Set<String> animals = {'Kucing', 'Anjing', 'Burung', 'Kucing'};
  print("Set Hewan Awal: $animals");

  animals.add('Ikan');
  animals.remove('Burung');
  print("Set Hewan Setelah Manipulasi: $animals");
  print("Apakah set mengandung 'Kucing'? ${animals.contains('Kucing')}");

  print("\n=== MAP ===");
  Map<String, String> student = {
    'nama': 'Budi',
    'nim': '12345',
    'jurusan': 'Informatika',
  };
  print("Map Mahasiswa Awal: $student");
  print("Nama: ${student['nama']}, NIM: ${student['nim']}");

  student['angkatan'] = '2022';
  student['nama'] = 'Andi';
  student.remove('jurusan');
  print("Map Mahasiswa Setelah Manipulasi: $student");

  print("\n=== LOOPING ===");
  print("For loop (dengan index):");
  for (int i = 0; i < fruits.length; i++) {
    print("Buah ke-$i: ${fruits[i]}");
  }

  print("\nFor-in (foreach):");
  for (var fruit in fruits) {
    print("Buah: $fruit");
  }

  print("\nWhile loop:");
  int i = 0;
  while (i < animals.length) {
    print("Hewan ke-$i: ${animals.elementAt(i)}");
    i++;
  }

  print("\nDo-while loop:");
  int j = 0;
  do {
    print("Key Map ke-$j: ${student.keys.elementAt(j)} => ${student.values.elementAt(j)}");
    j++;
  } while (j < student.length);
}
