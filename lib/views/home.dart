import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:produk/views/produk/add_produk.dart';
import 'package:produk/views/produk/edit_produk.dart';
import 'package:produk/views/produk/detail_produk.dart'; 
import '../../models/api.dart';
import '../../models/mproduk.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<MProduk> listProduk = [];
  bool isLoading = false;

  getProduk() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(Uri.parse(BaseUrl.lihatProduk));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          listProduk = (data as List).map((i) => MProduk.fromJson(i)).toList();
        });
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Future hapusProduk(String id) async {
    try {
      var response = await http.post(
        Uri.parse(BaseUrl.hapusProduk),
        body: {"id": id},
      );
      if (response.statusCode == 200) {
        getProduk();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Produk Berhasil Dihapus")),
        );
      }
    } catch (e) {
      debugPrint("Error Hapus: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    getProduk();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Produk", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : listProduk.isEmpty
              ? const Center(child: Text("Produk Kosong"))
              : RefreshIndicator( 
                  onRefresh: () => getProduk(),
                  child: ListView.builder(
                    itemCount: listProduk.length,
                    itemBuilder: (context, i) {
                      final pd = listProduk[i];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailProduk(produk: pd),
                              ),
                            );
                          },
                          leading: Hero(
                            tag: pd.id,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                pd.foto,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image, size: 50),
                              ),
                            ),
                          ),
                          title: Text(pd.namaProduk, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("Rp ${pd.harga} | Stok: ${pd.stok}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.orange),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => EditProduk(produk: pd)),
                                  ).then((value) => getProduk());
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  _konfirmasiHapus(pd);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddProduk()),
          ).then((value) {
            if (value == true) getProduk();
          });
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _konfirmasiHapus(MProduk pd) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Produk?"),
        content: Text("Yakin ingin menghapus ${pd.namaProduk}?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              hapusProduk(pd.id);
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}