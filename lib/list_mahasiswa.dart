import 'package:flutter/material.dart';
import 'mahasiswa.dart';
import 'form_mahasiswa.dart';
import 'detail_mahasiswa.dart';

class HalamanList extends StatefulWidget {
  const HalamanList({super.key});

  @override
  State<HalamanList> createState() => _HalamanListState();
}

class _HalamanListState extends State<HalamanList> {
  List<Mahasiswa> listMahasiswa = [];

  void _bukaForm({Mahasiswa? data, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FormMahasiswa(dataEdit: data)),
    );

    if (result != null && result is Mahasiswa) {
      setState(() {
        if (index != null) {
          listMahasiswa[index] = result;
        } else {
          listMahasiswa.add(result);
        }
      });
    }
  }

  void _hapusData(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Data?"),
        content: Text(
          "Yakin ingin menghapus data ${listMahasiswa[index].nama}?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                listMahasiswa.removeAt(index);
              });
              Navigator.pop(ctx);
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color lilacPrimary = Color(0xFF7E57C2); // Lilac tua elegan
    const Color lilacBackground = Color(0xFFF5F0FF); // Lilac soft

    return Scaffold(
      backgroundColor: lilacBackground,
      appBar: AppBar(
        title: const Text("DAFTAR MAHASISWA"),
        backgroundColor: lilacPrimary,
        foregroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
            tooltip: "Keluar",
          ),
        ],
      ),

      body: listMahasiswa.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.folder_off_outlined,
                    size: 80,
                    color: lilacPrimary.withOpacity(0.4),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Belum ada data",
                    style: TextStyle(color: lilacPrimary.withOpacity(0.7)),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: listMahasiswa.length,
              itemBuilder: (context, index) {
                final mhs = listMahasiswa[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: lilacPrimary,
                      child: Text(
                        mhs.nama.isNotEmpty ? mhs.nama[0].toUpperCase() : "?",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      mhs.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: lilacPrimary,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("NPM: ${mhs.npm}"),
                          Text("Prodi: ${mhs.prodi}"),
                        ],
                      ),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailMahasiswa(mahasiswa: mhs),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: lilacPrimary),
                          onPressed: () => _bukaForm(data: mhs, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _hapusData(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: lilacPrimary,
        foregroundColor: Colors.white,
        onPressed: () => _bukaForm(),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}
