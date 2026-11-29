import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../data/penyimpanan.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'buku_screen.dart';
import 'jurnal_screen.dart';

/// Daftar buku dan jurnal yang ditandai favorit (tersimpan permanen).
class DaftarBacaScreen extends StatefulWidget {
  const DaftarBacaScreen({super.key});

  @override
  State<DaftarBacaScreen> createState() => _DaftarBacaScreenState();
}

class _DaftarBacaScreenState extends State<DaftarBacaScreen> {
  Future<void> _bukaDetail(Widget halaman) async {
    await buka(context, halaman);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final buku =
        dataBuku.where((b) => Simpanan.favoritBuku.contains(b.judul)).toList();
    final jurnal = dataJurnal
        .where((j) => Simpanan.favoritJurnal.contains(j.judul))
        .toList();
    final total = buku.length + jurnal.length;

    return HalamanBorneo(
      judul: 'Daftar Baca Saya',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: '$total bahan bacaan',
            sub: '${buku.length} buku dan ${jurnal.length} jurnal tersimpan',
            ikon: Icons.favorite_rounded,
          ),
          if (total == 0)
            Padding(
              padding: const EdgeInsets.all(28),
              child: Text(
                'Belum ada yang disimpan. Ketuk ikon hati pada halaman detail buku atau jurnal.',
                textAlign: TextAlign.center,
                style: Tema.isi(14, warna: Warna.teksAbu),
              ),
            ),
          for (final b in buku)
            KartuBorneo(
              onTap: () => _bukaDetail(DetailBukuScreen(buku: b)),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 56,
                    decoration: BoxDecoration(
                      color: b.warna,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.eco_rounded,
                        color: Warna.aksen, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(b.judul, style: Tema.judul(14.5)),
                        const SizedBox(height: 2),
                        Text(b.penulis,
                            style: Tema.isi(12.5, warna: Warna.teksAbu)),
                      ],
                    ),
                  ),
                  const Lencana('Buku'),
                ],
              ),
            ),
          for (final j in jurnal)
            KartuBorneo(
              onTap: () => _bukaDetail(DetailJurnalScreen(jurnal: j)),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Warna.hijauMuda,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.article_rounded,
                        color: Warna.primer, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(j.judul,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Tema.judul(14.5)),
                        const SizedBox(height: 2),
                        Text('${j.penulis}, ${j.tahun}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Tema.isi(12.5, warna: Warna.teksAbu)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Lencana('Jurnal', warna: Warna.kuningTua),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
