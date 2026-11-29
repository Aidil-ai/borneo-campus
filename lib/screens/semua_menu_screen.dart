import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'menu_router.dart';

class SemuaMenuScreen extends StatelessWidget {
  const SemuaMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HalamanBorneo(
      judul: 'Semua Menu',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: '${dataMenu.length} menu akademik',
            sub: 'Ketuk menu untuk membuka halamannya',
            ikon: Icons.apps_rounded,
          ),
          for (final m in dataMenu)
            KartuBorneo(
              onTap: () => buka(context, halamanMenu(m.judul)),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: m.warna,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(m.ikon, color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.judul, style: Tema.judul(15)),
                        const SizedBox(height: 2),
                        Text(m.deskripsi,
                            style: Tema.isi(12.5, warna: Warna.teksAbu)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded,
                      color: Warna.teksAbu),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
