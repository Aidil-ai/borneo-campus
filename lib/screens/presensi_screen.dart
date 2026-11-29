import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../data/penyimpanan.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'scan_qr_screen.dart';

const Color _warnaHadir = Warna.primer;
const Color _warnaIzin = Warna.aksen;
const Color _warnaSakit = Color(0xFF84CC16);
const Color _warnaAlpa = Warna.merah;

class PresensiScreen extends StatefulWidget {
  const PresensiScreen({super.key});

  @override
  State<PresensiScreen> createState() => _PresensiScreenState();
}

class _PresensiScreenState extends State<PresensiScreen> {
  Widget _bagian(int jumlah, Color warna) {
    if (jumlah == 0) return const SizedBox.shrink();
    return Expanded(
      flex: jumlah,
      child: Container(height: 10, color: warna),
    );
  }

  Widget _legenda(String label, int jumlah, Color warna) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: warna, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text('$label $jumlah', style: Tema.isi(12.5, tebal: FontWeight.w700)),
      ],
    );
  }

  Future<void> _scan() async {
    await buka(context, const ScanQrScreen());
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final totalHadir = dataMataKuliah.fold<int>(0, (a, m) => a + m.hadir);
    final totalSemua =
        dataMataKuliah.fold<int>(0, (a, m) => a + m.totalPertemuan);
    final rata = (totalHadir * 100 / totalSemua).round();

    return HalamanBorneo(
      judul: 'Presensi',
      fab: FloatingActionButton.extended(
        onPressed: _scan,
        backgroundColor: Warna.aksen,
        foregroundColor: Warna.primer,
        icon: const Icon(Icons.qr_code_scanner_rounded),
        label: Text('Scan QR', style: Tema.judul(14, warna: Warna.primer)),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          BannerRingkas(
            judul: 'Kehadiran $rata%',
            sub: '$totalHadir hadir dari $totalSemua pertemuan',
            ikon: Icons.fact_check_rounded,
          ),
          if (Simpanan.riwayatScan.isNotEmpty) ...[
            const JudulBagian('Presensi QR terakhir'),
            for (final r in Simpanan.riwayatScan.take(3))
              KartuBorneo(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                margin: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(Icons.verified_rounded, color: Warna.sekunder),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(r.split('|')[1],
                          style: Tema.isi(14, tebal: FontWeight.w700)),
                    ),
                    Text(r.split('|')[2],
                        style: Tema.isi(13, warna: Warna.teksAbu)),
                  ],
                ),
              ),
            const SizedBox(height: 8),
          ],
          const JudulBagian('Rekap per mata kuliah'),
          for (final m in dataMataKuliah)
            KartuBorneo(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(m.nama, style: Tema.judul(14.5))),
                      const SizedBox(width: 8),
                      Text('${(m.persenHadir * 100).round()}%',
                          style: Tema.judul(18, warna: Warna.primer)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Row(
                      children: [
                        _bagian(m.hadir, _warnaHadir),
                        _bagian(m.izin, _warnaIzin),
                        _bagian(m.sakit, _warnaSakit),
                        _bagian(m.alpa, _warnaAlpa),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 14,
                    runSpacing: 6,
                    children: [
                      _legenda('Hadir', m.hadir, _warnaHadir),
                      _legenda('Izin', m.izin, _warnaIzin),
                      _legenda('Sakit', m.sakit, _warnaSakit),
                      _legenda('Alpa', m.alpa, _warnaAlpa),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
