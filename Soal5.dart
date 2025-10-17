int cariBatas(List<int> pohon, int M) {
  int kiri = 0;
  int kanan = pohon.reduce((a, b) => a > b ? a : b);
  int hasil = -1;

  while (kiri <= kanan) {
    int mid = (kiri + kanan) ~/ 2;
    int total = 0;

    for (var tinggi in pohon) {
      if (tinggi > mid) {
        total += tinggi - mid;
      }
    }

    if (total >= M) {
      hasil = mid;
      kiri = mid + 1; // coba lebih tinggi
    } else {
      kanan = mid - 1; // turunkan batas
    }
  }
  return hasil;
}

void main() {
  List<int> pohon = [4, 42, 40, 26, 46];
  int M = 20;

  int batas = cariBatas(pohon, M);
  print("Batas ketinggian maksimum: $batas");
}
