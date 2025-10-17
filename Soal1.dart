class Kendaraan {
  void jalan() {
    print("Kendaraan sedang berjalan");
  }
}

class Mobil extends Kendaraan {
  void klakson() {
    print("Mobil membunyikan klakson: Tin tin!");
  }
}

class Motor extends Kendaraan {
  @override
  void jalan() {
    print("Motor melaju di jalan raya");
  }

  void bunyiMesin() {
    print("Motor berbunyi: Brummm!!");
  }
}

class Pesawat extends Kendaraan {
  @override
  void jalan() {
    print("Pesawat terbang di udara!");
  }
}

void main() {
  var k = Kendaraan();
  k.jalan();

  var m = Mobil();
  m.jalan();
  m.klakson();

  var motor = Motor();
  motor.jalan();
  motor.bunyiMesin();

  var p = Pesawat();
  p.jalan();
}
