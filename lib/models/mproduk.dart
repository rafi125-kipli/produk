class MProduk {
  final String id;
  final String namaProduk;
  final String harga;
  final String stok;
  final String deskripsi;
  final String foto;

  MProduk({
    required this.id,
    required this.namaProduk,
    required this.harga,
    required this.stok,
    required this.deskripsi, 
    required this.foto,
  });

  factory MProduk.fromJson(Map<String, dynamic> json) {
    return MProduk(
      id: json['id']?.toString() ?? '0',
      namaProduk: json['nama_produk']?.toString() ?? '',
      harga: json['harga']?.toString() ?? '0',
      stok: json['stok']?.toString() ?? '0',
      deskripsi: json['deskripsi']?.toString() ?? 'Tidak ada deskripsi', 
      foto: json['foto']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_produk': namaProduk,
      'harga': harga,
      'stok': stok,
      'deskripsi': deskripsi, 
      'foto': foto,
    };
  }
}