// // // // // // void main() {
// // // // //   print("Hello, World!");
// // // // // } 

// // // // int tambah(int a, int b) {
// // // //   return a + b;
// // // // }   

// // // // void main() {
// // // //   int hasil = tambah(5, 3);
// // // //   print("Hasil penjumlahan: $hasil");
// // // // } 

// // // int kurang(int a, int b) {
// // //   return a - b;
// // // }

// // // void main() {
// // //   int hasil = kurang(10, 4);
// // //   print("Hasil pengurangan: $hasil");
// // // }

// // import 'dart:math';

// // void main() {
// //   print('Hello, Pipit');

// // var randomNumber = Random().nextInt(100);
// // print('Random number: $randomNumber');

// // var waktuSekarang = DateTime.now();
// // print('Waktu sekarang: $waktuSekarang');  
// // } 

// Future<void> fetchData() async {
//   print("Mengambil Data...");
//   await Future.delayed(Duration(seconds: 2));
//   print("Data berhasil diambil!");
// }

// void main() {
//   fetchData();
//   print("Program tetap berjalan...");
// }


void main() {
  try {
    int hasil = 10 ~/ 0; // Membagi dengan nol
    print("Hasil: $hasil");
  } catch (e) {
    print("Terjadi kesalahan: $e");
  } finally {
    print("Selesei mencoba operasi.");
  }
}
