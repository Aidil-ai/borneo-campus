import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'buku_screen.dart';
import 'jurnal_screen.dart';
import 'mata_kuliah_screen.dart';
import 'pengumuman_screen.dart';
import 'tugas_screen.dart';

/// Pencarian global: mata kuliah, buku, jurnal, pengumuman, dan tugas.
class PencarianScreen extends StatefulWidget {
  const PencarianScreen({super.key});

  @override
  State<PencarianScreen> createState() => _PencarianScreenState();
}

class _PencarianScreenState extends State<PencarianScreen> {
  String _kata = '';

  Widget _hasil(IconData ikon, String judul, String sub, VoidCallback aksi) {
    return KartuBorneo(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      margin: const EdgeInsets.only(bottom: 8),
      onTap: aksi,
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Warna.hijauMuda,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(ikon, color: Warna.primer, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Tema.judul(14)),
                Text(sub,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Tema.isi(12.5, warna: Warna.teksAbu)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _bagian(String judul, List<Widget> isi) {
    if (isi.isEmpty) return const [];
    return [
      Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 8),
        child: Text(judul, style: Tema.judul(15, warna: Warna.primer)),
      ),
      ...isi,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final k = _kata.trim().toLowerCase();
    bool cocok(String s) => s.toLowerCase().contains(k);
    final aktif = k.isNotEmpty;

    final mk = !aktif
        ? <MataKuliah>[]
        : dataMataKuliah
            .where((m) => cocok(m.nama) || cocok(m.kode) || cocok(m.dosen))
            .toList();
    final buku = !aktif
        ? <Buku>[]
        : dataBuku.where((b) => cocok(b.judul) || cocok(b.penulis)).toList();
    final jurnal = !aktif
        ? <Jurnal>[]
        : dataJurnal.where((j) => cocok(j.judul) || cocok(j.penulis)).toList();
    final info = !aktif
        ? <Pengumuman>[]
        : dataPengumuman.where((p) => cocok(p.judul) || cocok(p.isi)).toList();
    final tugas = !aktif
        ? <Tugas>[]
        : dataTugas.where((t) => cocok(t.judul) || cocok(t.mk)).toList();

    final kosong = aktif &&
        mk.isEmpty &&
        buku.isEmpty &&
        jurnal.isEmpty &&
        info.isEmpty &&
        tugas.isEmpty;

    return HalamanBorneo(
      judul: 'Pencarian',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            autofocus: true,
            onChanged: (v) => setState(() => _kata = v),
            style: Tema.isi(15),
            decoration: InputDecoration(
              hintText: 'Cari mata kuliah, buku, jurnal, tugas',
              hintStyle: Tema.isi(14, warna: Warna.teksAbu),
              prefixIcon: const Icon(Icons.search_rounded, color: Warna.primer),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          if (!aktif)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                'Ketik kata kunci untuk mencari di seluruh menu akademik.',
                textAlign: TextAlign.center,
                style: Tema.isi(14, warna: Warna.teksAbu),
              ),
            ),
          if (kosong)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                'Tidak ada hasil untuk "$_kata".',
                textAlign: TextAlign.center,
                style: Tema.isi(14, warna: Warna.teksAbu),
              ),
            ),
          ..._bagian('Mata Kuliah', [
            for (final m in mk)
              _hasil(Icons.menu_book_rounded, m.nama, '${m.kode}, ${m.dosen}',
                  () => buka(context, DetailMataKuliahScreen(mk: m))),
          ]),
          ..._bagian('Buku', [
            for (final b in buku)
              _hasil(Icons.auto_stories_rounded, b.judul, b.penulis,
                  () => buka(context, DetailBukuScreen(buku: b))),
          ]),
          ..._bagian('Jurnal', [
            for (final j in jurnal)
              _hasil(Icons.article_rounded, j.judul, j.penulis,
                  () => buka(context, DetailJurnalScreen(jurnal: j))),
          ]),
          ..._bagian('Pengumuman', [
            for (final p in info)
              _hasil(Icons.campaign_rounded, p.judul, p.tanggal,
                  () => buka(context, DetailPengumumanScreen(pengumuman: p))),
          ]),
          ..._bagian('Tugas', [
            for (final t in tugas)
              _hasil(Icons.assignment_turned_in_rounded, t.judul, t.mk,
                  () => buka(context, const TugasScreen())),
          ]),
        ],
      ),
    );
  }
}
