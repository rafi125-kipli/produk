import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../models/api.dart';
import '../../models/mproduk.dart';

class EditProduk extends StatefulWidget {
  final MProduk produk;
  const EditProduk({super.key, required this.produk});

  @override
  State<EditProduk> createState() => _EditProdukState();
}

class _EditProdukState extends State<EditProduk> {
  late TextEditingController txtNama;
  late TextEditingController txtHarga;
  late TextEditingController txtStok;
  late TextEditingController txtUrlFoto;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    txtNama = TextEditingController(text: widget.produk.namaProduk);
    txtHarga = TextEditingController(text: widget.produk.harga);
    txtStok = TextEditingController(text: widget.produk.stok);
    txtUrlFoto = TextEditingController(text: widget.produk.foto);
  }

  Future perbarui() async {
    if (txtNama.text.isEmpty || txtHarga.text.isEmpty || txtUrlFoto.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Data tidak boleh kosong!")));
      return;
    }

    setState(() => isLoading = true);

    try {
      var response = await http.post(
        Uri.parse(BaseUrl.editProduk),
        body: {
          "id": widget.produk.id, 
          "nama_produk": txtNama.text,
          "harga": txtHarga.text,
          "stok": txtStok.text,
          "foto": txtUrlFoto.text,
        },
      );

      if (response.statusCode == 200) {
        if (!mounted) return;
        Navigator.pop(context, true); 
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Produk Berhasil Diubah")));
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Produk")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              children: [
                TextField(controller: txtNama, decoration: const InputDecoration(labelText: "Nama Produk", border: OutlineInputBorder())),
                const SizedBox(height: 15),
                TextField(controller: txtHarga, decoration: const InputDecoration(labelText: "Harga", border: OutlineInputBorder()), keyboardType: TextInputType.number),
                const SizedBox(height: 15),
                TextField(controller: txtStok, decoration: const InputDecoration(labelText: "Stok", border: OutlineInputBorder()), keyboardType: TextInputType.number),
                const SizedBox(height: 15),
                TextField(
                  controller: txtUrlFoto, 
                  decoration: const InputDecoration(labelText: "URL Foto Baru", border: OutlineInputBorder(), prefixIcon: Icon(Icons.link)),
                  onChanged: (val) => setState(() {}),
                ),
                const SizedBox(height: 20),
                const Text("Preview Foto:"),
                const SizedBox(height: 5),
                Container(
                  height: 150, width: double.infinity,
                  decoration: BoxDecoration(color: Colors.grey[100], border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(10)),
                  child: Image.network(
                    txtUrlFoto.text, 
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                  ),
                ),
                const SizedBox(height: 30),
                isLoading 
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: perbarui, 
                      style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50), backgroundColor: Colors.blue, foregroundColor: Colors.white),
                      child: const Text("SIMPAN PERUBAHAN"),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}