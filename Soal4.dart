class Mahasiswa {
  String nama;
  Mahasiswa(this.nama);
}

class Universitas {
  List<Mahasiswa> daftarMhs = [];
}

class Mesin {
  void nyala() {
    print("Mesin menyala..");
  }
}

class MobilKomposisi {
  final Mesin mesin = Mesin(); // Komposisi
  void nyalakanMobil() {
    mesin.nyala();
    print("Mobil siap jalan!");
  }
}

void main() {
  print("===== Agregasi =====");
  Universitas? u = Universitas(); // dibuat nullable
  var mhs1 = Mahasiswa("Budi");
  var mhs2 = Mahasiswa("Ani");
  u.daftarMhs.addAll([mhs1, mhs2]);
  print("Mahasiswa di universitas: ${u.daftarMhs.map((m) => m.nama).toList()}");

  u = null; // universitas dihapus
  print("Mahasiswa tetap ada: ${mhs1.nama}, ${mhs2.nama}");

  print("\n===== Komposisi =====");
  MobilKomposisi? mobil = MobilKomposisi(); // dibuat nullable
  mobil.nyalakanMobil();
  mobil = null; // mobil dihapus → mesin ikut hilang
  print("Mobil dihapus, mesin juga dianggap hilang.");
}
