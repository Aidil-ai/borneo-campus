import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../data/penyimpanan.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

/// Sampul buku digambar dengan kode (tanpa file gambar).
class CoverBuku extends StatelessWidget {
  final Buku buku;
  const CoverBuku({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.only(
      topLeft: Radius.circular(8),
      topRight: Radius.circular(22),
      bottomLeft: Radius.circular(8),
      bottomRight: Radius.circular(22),
    );
    return Material(
      type: MaterialType.transparency,
      child: Container(
      decoration: BoxDecoration(
        color: buku.warna,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: buku.warna.withOpacity(0.35),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: MotifPainter(Colors.white.withOpacity(0.10)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.eco_rounded, color: Warna.aksen, size: 22),
                  const Spacer(),
                  Text(buku.judul,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: Tema.judul(14, warna: Colors.white)),
                  const SizedBox(height: 6),
                  Text(buku.penulis,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Tema.isi(11, warna: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

class BukuScreen extends StatefulWidget {
  const BukuScreen({super.key});

  @override
  State<BukuScreen> createState() => _BukuScreenState();
}

class _BukuScreenState extends State<BukuScreen> {
  String _kata = '';

  @override
  Widget build(BuildContext context) {
    final hasil = dataBuku.where((b) {
      final k = _kata.toLowerCase();
      return b.judul.toLowerCase().contains(k) ||
          b.penulis.toLowerCase().contains(k);
    }).toList();

    return HalamanBorneo(
      judul: 'Buku',
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _kata = v),
              style: Tema.isi(15),
              decoration: InputDecoration(
                hintText: 'Cari judul atau penulis',
                hintStyle: Tema.isi(14, warna: Warna.teksAbu),
                prefixIcon:
                    const Icon(Icons.search_rounded, color: Warna.primer),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        'Tidak ada buku untuk "$_kata". Coba kata kunci lain.',
                        textAlign: TextAlign.center,
                        style: Tema.isi(14, warna: Warna.teksAbu),
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: hasil.length,
                    itemBuilder: (context, i) {
                      final b = hasil[i];
                      return GestureDetector(
                        onTap: () async {
                          await buka(context, DetailBukuScreen(buku: b));
                          if (mounted) setState(() {});
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: Hero(
                                      tag: 'cover_${b.judul}',
                                      child: CoverBuku(buku: b),
                                    ),
                                  ),
                                  if (Simpanan.favoritBuku.contains(b.judul))
                                    const Positioned(
                                      right: 10,
                                      top: 10,
                                      child: Icon(Icons.favorite_rounded,
                                          color: Warna.aksen, size: 22),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(b.judul,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Tema.judul(13)),
                            Text(b.penulis,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style:
                                    Tema.isi(12, warna: Warna.teksAbu)),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class DetailBukuScreen extends StatefulWidget {
  final Buku buku;
  const DetailBukuScreen({super.key, required this.buku});

  @override
  State<DetailBukuScreen> createState() => _DetailBukuScreenState();
}

class _DetailBukuScreenState extends State<DetailBukuScreen> {
  late bool _favorit;

  @override
  void initState() {
    super.initState();
    _favorit = Simpanan.favoritBuku.contains(widget.buku.judul);
  }

  void _ubah() {
    setState(() => _favorit = Simpanan.ubahFavoritBuku(widget.buku.judul));
    tampilPesan(
      context,
      _favorit ? 'Ditambahkan ke daftar baca' : 'Dihapus dari daftar baca',
    );
  }

  @override
  Widget build(BuildContext context) {
    final buku = widget.buku;
    return HalamanBorneo(
      judul: 'Detail Buku',
      aksi: [
        IconButton(
          tooltip: 'Daftar baca',
          onPressed: _ubah,
          icon: Icon(
            _favorit ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: _favorit ? Warna.aksen : Colors.white,
          ),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: SizedBox(
              width: 180,
              height: 250,
              child: Hero(
                tag: 'cover_${buku.judul}',
                child: CoverBuku(buku: buku),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(buku.judul, style: Tema.judul(22)),
          const SizedBox(height: 4),
          Text(buku.penulis, style: Tema.isi(15, warna: Warna.teksAbu)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Lencana(buku.kategori),
              Lencana('${buku.tahun}', warna: Warna.kuningTua),
              Lencana('${buku.halaman} halaman', warna: Warna.sekunder),
            ],
          ),
          const SizedBox(height: 20),
          Text('Sinopsis', style: Tema.judul(16)),
          const SizedBox(height: 6),
          Text(buku.sinopsis, style: Tema.isi(14.5)),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _ubah,
            icon: Icon(_favorit
                ? Icons.bookmark_remove_rounded
                : Icons.bookmark_add_rounded),
            label: Text(
                _favorit ? 'Hapus dari daftar baca' : 'Tambah ke daftar baca',
                style: Tema.judul(15, warna: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Warna.primer,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
