import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../data/penyimpanan.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class JurnalScreen extends StatefulWidget {
  const JurnalScreen({super.key});

  @override
  State<JurnalScreen> createState() => _JurnalScreenState();
}

class _JurnalScreenState extends State<JurnalScreen> {
  String _kategori = 'Semua';
  String _kata = '';

  @override
  Widget build(BuildContext context) {
    final semuaKategori = <String>['Semua', ...{for (final j in dataJurnal) j.kategori}];
    // Gabungan filter kategori dan pencarian judul atau penulis.
    final kunci = _kata.trim().toLowerCase();
    final hasil = dataJurnal.where((j) {
      final cocokKategori = _kategori == 'Semua' || j.kategori == _kategori;
      final cocokKata = kunci.isEmpty ||
          j.judul.toLowerCase().contains(kunci) ||
          j.penulis.toLowerCase().contains(kunci);
      return cocokKategori && cocokKata;
    }).toList();

    return HalamanBorneo(
      judul: 'Jurnal',
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: TextField(
              onChanged: (v) => setState(() => _kata = v),
              style: Tema.isi(14),
              decoration: InputDecoration(
                hintText: 'Cari judul atau penulis jurnal',
                hintStyle: Tema.isi(14, warna: Warna.teksAbu),
                prefixIcon:
                    const Icon(Icons.search_rounded, color: Warna.teksAbu),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              itemCount: semuaKategori.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final k = semuaKategori[i];
                final aktif = k == _kategori;
                return ChoiceChip(
                  label: Text(k,
                      style: Tema.isi(13,
                          warna: aktif ? Colors.white : Warna.teks,
                          tebal: FontWeight.w800)),
                  selected: aktif,
                  showCheckmark: false,
                  selectedColor: Warna.primer,
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                  onSelected: (_) => setState(() => _kategori = k),
                );
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                if (hasil.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text('Jurnal tidak ditemukan.',
                          style: Tema.isi(14, warna: Warna.teksAbu)),
                    ),
                  ),
                for (final j in hasil)
                  KartuBorneo(
                    onTap: () async {
                      await buka(context, DetailJurnalScreen(jurnal: j));
                      if (mounted) setState(() {});
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Lencana(j.kategori),
                            if (Simpanan.favoritJurnal.contains(j.judul))
                              const Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Icon(Icons.favorite_rounded,
                                    color: Warna.kuningTua, size: 18),
                              ),
                            const Spacer(),
                            Text('${j.tahun}',
                                style: Tema.isi(13,
                                    warna: Warna.teksAbu,
                                    tebal: FontWeight.w700)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(j.judul, style: Tema.judul(15)),
                        const SizedBox(height: 6),
                        Text(j.penulis,
                            style: Tema.isi(13, warna: Warna.teksAbu)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DetailJurnalScreen extends StatefulWidget {
  final Jurnal jurnal;
  const DetailJurnalScreen({super.key, required this.jurnal});

  @override
  State<DetailJurnalScreen> createState() => _DetailJurnalScreenState();
}

class _DetailJurnalScreenState extends State<DetailJurnalScreen> {
  late bool _favorit;

  @override
  void initState() {
    super.initState();
    _favorit = Simpanan.favoritJurnal.contains(widget.jurnal.judul);
  }

  void _ubah() {
    setState(() => _favorit = Simpanan.ubahFavoritJurnal(widget.jurnal.judul));
    tampilPesan(
      context,
      _favorit ? 'Jurnal disimpan ke daftar baca' : 'Jurnal dihapus dari daftar baca',
    );
  }

  @override
  Widget build(BuildContext context) {
    final jurnal = widget.jurnal;
    return HalamanBorneo(
      judul: 'Detail Jurnal',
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
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Lencana(jurnal.kategori),
              Lencana('${jurnal.tahun}', warna: Warna.kuningTua),
            ],
          ),
          const SizedBox(height: 14),
          Text(jurnal.judul, style: Tema.judul(21)),
          const SizedBox(height: 10),
          Text(jurnal.penulis, style: Tema.isi(15, warna: Warna.teksAbu)),
          const SizedBox(height: 2),
          Text(jurnal.penerbit,
              style: Tema.isi(13.5,
                  warna: Warna.sekunder, tebal: FontWeight.w700)),
          const SizedBox(height: 22),
          KartuBorneo(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Abstrak', style: Tema.judul(16)),
                const SizedBox(height: 8),
                Text(jurnal.abstrak, style: Tema.isi(14.5)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _ubah,
            icon: Icon(_favorit
                ? Icons.bookmark_rounded
                : Icons.bookmark_border_rounded),
            label: Text(_favorit ? 'Hapus dari daftar baca' : 'Simpan jurnal',
                style: Tema.judul(15, warna: Warna.primer)),
            style: OutlinedButton.styleFrom(
              foregroundColor: Warna.primer,
              side: const BorderSide(color: Warna.primer, width: 1.4),
              padding: const EdgeInsets.symmetric(vertical: 14),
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
