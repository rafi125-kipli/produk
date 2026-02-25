import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../models/api.dart';

class AddProduk extends StatefulWidget {
  const AddProduk({super.key});

  @override
  State<AddProduk> createState() => _AddProdukState();
}

class _AddProdukState extends State<AddProduk> {
  final txtNama = TextEditingController();
  final txtHarga = TextEditingController();
  final txtStok = TextEditingController();
  final txtDeskripsi = TextEditingController(); 
  final txtUrlFoto = TextEditingController();
  
  bool isLoading = false;

  Future simpan() async {
    if (txtNama.text.isEmpty || txtHarga.text.isEmpty || 
        txtStok.text.isEmpty || txtDeskripsi.text.isEmpty || txtUrlFoto.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lengkapi semua data!")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      var response = await http.post(
        Uri.parse(BaseUrl.tambahProduk),
        body: {
          "nama_produk": txtNama.text,
          "harga": txtHarga.text,
          "stok": txtStok.text,
          "deskripsi": txtDeskripsi.text, 
          "foto": txtUrlFoto.text,
        },
      );

      debugPrint("Respon Server: ${response.body}");

      if (response.statusCode == 200) {
        if (!mounted) return;
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Produk Berhasil Ditambah")),
        );
      } else {
        throw "Gagal menyimpan (Status: ${response.statusCode})";
      }
    } catch (e) {
      debugPrint("Error detail: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Kesalahan: $e")),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Produk (URL)")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              children: [
                TextField(
                  controller: txtNama, 
                  decoration: const InputDecoration(labelText: "Nama Produk", border: OutlineInputBorder())
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: txtHarga, 
                  decoration: const InputDecoration(labelText: "Harga", border: OutlineInputBorder()), 
                  keyboardType: TextInputType.number
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: txtStok, 
                  decoration: const InputDecoration(labelText: "Stok", border: OutlineInputBorder()), 
                  keyboardType: TextInputType.number
                ),
                const SizedBox(height: 15),
                
                
                TextField(
                  controller: txtDeskripsi, 
                  maxLines: 3, 
                  decoration: const InputDecoration(
                    labelText: "Deskripsi Produk", 
                    hintText: "Contoh: Bahan awet, warna tidak luntur...",
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 15),
                
                TextField(
                  controller: txtUrlFoto, 
                  decoration: const InputDecoration(
                    labelText: "URL Foto Produk", 
                    hintText: "https://example.com/gambar.jpg",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.link)
                  ),
                  onChanged: (val) => setState(() {}),
                ),
                const SizedBox(height: 20),
                const Text("Preview Gambar:"),
                const SizedBox(height: 5),
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: Border.all(color: Colors.grey), 
                    borderRadius: BorderRadius.circular(10)
                  ),
                  child: txtUrlFoto.text.isEmpty 
                      ? const Icon(Icons.image_not_supported, size: 50, color: Colors.grey)
                      : Image.network(
                          txtUrlFoto.text, 
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => const Center(
                            child: Text("URL Gambar Tidak Valid", style: TextStyle(color: Colors.red)),
                          ),
                        ),
                ),
                const SizedBox(height: 30),
                isLoading 
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: simpan, 
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50), 
                        backgroundColor: Colors.blue, 
                        foregroundColor: Colors.white
                      ),
                      child: const Text("SIMPAN PRODUK"),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}