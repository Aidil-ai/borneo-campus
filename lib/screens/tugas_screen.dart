import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../data/penyimpanan.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class TugasScreen extends StatefulWidget {
  const TugasScreen({super.key});

  @override
  State<TugasScreen> createState() => _TugasScreenState();
}

class _TugasScreenState extends State<TugasScreen> {
  // Filter status: Semua, Belum, atau Selesai.
  String _filter = 'Semua';

  Color _warnaSisa(Tugas t) {
    final s = t.sisaHari;
    if (s == null) return Warna.kuningTua;
    if (s <= 1) return Warna.merah;
    if (s <= 3) return Warna.kuningTua;
    return Warna.sekunder;
  }

  void _ubah(Tugas t) {
    setState(() => t.selesai = !t.selesai);
    Simpanan.simpanTugas();
    tampilPesan(
      context,
      t.selesai ? 'Tugas ditandai selesai' : 'Tugas dikembalikan ke belum selesai',
    );
  }

  @override
  Widget build(BuildContext context) {
    final selesai = dataTugas.where((t) => t.selesai).length;
    final total = dataTugas.length;
    final daftar = dataTugas.where((t) {
      if (_filter == 'Belum') return !t.selesai;
      if (_filter == 'Selesai') return t.selesai;
      return true;
    }).toList();

    return HalamanBorneo(
      judul: 'Tugas',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BannerRingkas(
            judul: '$selesai dari $total tugas selesai',
            sub: selesai == total
                ? 'Semua beres. Kerja bagus!'
                : '${total - selesai} tugas menunggu dikerjakan',
            ikon: Icons.task_alt_rounded,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Wrap(
              spacing: 8,
              children: [
                for (final f in const ['Semua', 'Belum', 'Selesai'])
                  ChoiceChip(
                    label: Text(f,
                        style: Tema.isi(13,
                            warna: f == _filter ? Colors.white : Warna.teks,
                            tebal: FontWeight.w800)),
                    selected: f == _filter,
                    showCheckmark: false,
                    selectedColor: Warna.primer,
                    backgroundColor: Colors.white,
                    side: BorderSide.none,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
              ],
            ),
          ),
          if (daftar.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Center(
                child: Text('Tidak ada tugas pada kategori ini.',
                    style: Tema.isi(14, warna: Warna.teksAbu)),
              ),
            ),
          for (final t in daftar)
            KartuBorneo(
              warna: t.selesai ? Warna.hijauMuda.withOpacity(0.7) : Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: Checkbox(
                          value: t.selesai,
                          activeColor: Warna.primer,
                          onChanged: (_) => _ubah(t),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Lencana(
                        t.selesai ? 'Selesai' : t.labelSisa,
                        warna: t.selesai ? Warna.sekunder : _warnaSisa(t),
                      ),
                      const Spacer(),
                      const Icon(Icons.event_rounded,
                          size: 16, color: Warna.teksAbu),
                      const SizedBox(width: 4),
                      Text(t.tenggat,
                          style: Tema.isi(12.5,
                              warna: Warna.teksAbu, tebal: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    t.judul,
                    style: Tema.judul(15,
                            warna: t.selesai ? Warna.teksAbu : Warna.teks)
                        .copyWith(
                      decoration:
                          t.selesai ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(t.mk, style: Tema.isi(13, warna: Warna.teksAbu)),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: t.selesai
                        ? TextButton.icon(
                            onPressed: () => _ubah(t),
                            icon: const Icon(Icons.undo_rounded, size: 18),
                            label: const Text('Batalkan'),
                            style: TextButton.styleFrom(
                                foregroundColor: Warna.teksAbu),
                          )
                        : ElevatedButton.icon(
                            onPressed: () => _ubah(t),
                            icon: const Icon(Icons.check_rounded, size: 18),
                            label: Text('Tandai selesai',
                                style: Tema.isi(13,
                                    warna: Colors.white,
                                    tebal: FontWeight.w800)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Warna.primer,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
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
