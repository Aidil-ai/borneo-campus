import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  int get _baru => dataNotifikasi.where((n) => n.baru).length;

  @override
  Widget build(BuildContext context) {
    return HalamanBorneo(
      judul: 'Notifikasi',
      aksi: [
        TextButton(
          onPressed: _baru == 0
              ? null
              : () => setState(() {
                    for (final n in dataNotifikasi) {
                      n.baru = false;
                    }
                  }),
          child: Text('Tandai dibaca',
              style: Tema.isi(13,
                  warna: _baru == 0 ? Colors.white38 : Warna.aksen,
                  tebal: FontWeight.w800)),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: _baru == 0 ? 'Semua sudah dibaca' : '$_baru notifikasi baru',
            sub: 'Ketuk notifikasi untuk menandainya dibaca',
            ikon: Icons.notifications_active_rounded,
          ),
          for (final n in dataNotifikasi)
            KartuBorneo(
              warna: n.baru ? Colors.white : Warna.hijauMuda.withOpacity(0.6),
              onTap: () => setState(() => n.baru = false),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: n.baru ? Warna.primer : Warna.sekunder,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(n.ikon, color: Colors.white, size: 21),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(n.judul, style: Tema.judul(14.5)),
                        const SizedBox(height: 3),
                        Text(n.isi, style: Tema.isi(13, warna: Warna.teksAbu)),
                        const SizedBox(height: 6),
                        Text(n.waktu,
                            style: Tema.isi(11.5, warna: Warna.sekunder,
                                tebal: FontWeight.w700)),
                      ],
                    ),
                  ),
                  if (n.baru)
                    Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: const BoxDecoration(
                        color: Warna.aksen,
                        shape: BoxShape.circle,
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
