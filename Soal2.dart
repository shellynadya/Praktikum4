class RekeningBank {
  double _saldo = 0;

  void setor(double jumlah) {
    if (jumlah > 0) {
      _saldo += jumlah;
    } else {
      print("Jumlah setor harus positif!");
    }
  }

  void tarik(double jumlah) {
    if (_saldo >= jumlah) {
      _saldo -= jumlah;
    } else {
      print("Saldo tidak cukup!");
    }
  }

  double getSaldo() => _saldo;
}

void main() {
  var rekening = RekeningBank();
  rekening.setor(1000);
  print("Saldo: ${rekening.getSaldo()}");

  rekening.tarik(500);
  print("Saldo: ${rekening.getSaldo()}");

  rekening.setor(-50); // contoh invalid
}
