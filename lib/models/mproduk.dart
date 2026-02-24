class MProduk {
  final String id;
  final String namaProduk;
  final String harga;
  final String stok;
  final String foto;

  MProduk({
    required this.id,
    required this.namaProduk,
    required this.harga,
    required this.stok,
    required this.foto,
  });

  factory MProduk.fromJson(Map<String, dynamic> json) {
    return MProduk(
      id: json['id'].toString(),
      namaProduk: json['nama_produk'] ?? '',
      harga: json['harga'].toString(),
      stok: json['stok'].toString(),
      foto: json['foto'] ?? '',
    );
  }
}