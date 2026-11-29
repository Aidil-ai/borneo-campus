import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../data/penyimpanan.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

/// Simulasi presensi dengan memindai kode QR (tanpa kamera, hanya animasi).
class ScanQrScreen extends StatefulWidget {
  const ScanQrScreen({super.key});

  @override
  State<ScanQrScreen> createState() => _ScanQrScreenState();
}

class _ScanQrScreenState extends State<ScanQrScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _garis;
  int _pilihan = 0;
  int _status = 0; // 0 siap, 1 memindai, 2 berhasil
  String _jamCatat = '';

  @override
  void initState() {
    super.initState();
    _garis = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void dispose() {
    _garis.dispose();
    super.dispose();
  }

  Future<void> _pindai() async {
    setState(() => _status = 1);
    _garis.repeat(reverse: true);
    await Future.delayed(const Duration(milliseconds: 2200));
    if (!mounted) return;
    _garis.stop();
    await Simpanan.catatScan(dataMataKuliah[_pilihan]);
    if (!mounted) return;
    setState(() {
      _status = 2;
      _jamCatat = jamSekarang();
    });
  }

  Widget _bingkai() {
    const ukuran = 230.0;
    return Center(
      child: Container(
        width: ukuran,
        height: ukuran,
        decoration: BoxDecoration(
          color: Warna.teks,
          borderRadius: Tema.radiusKartu,
        ),
        child: ClipRRect(
          borderRadius: Tema.radiusKartu,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: MotifPainter(Colors.white.withOpacity(0.06)),
                ),
              ),
              Center(
                child: Icon(
                  _status == 2
                      ? Icons.check_circle_rounded
                      : Icons.qr_code_2_rounded,
                  size: 110,
                  color: _status == 2 ? Warna.aksen : Colors.white38,
                ),
              ),
              if (_status == 1)
                AnimatedBuilder(
                  animation: _garis,
                  builder: (context, _) => Positioned(
                    top: _garis.value * (ukuran - 4),
                    left: 14,
                    right: 14,
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: Warna.aksen,
                        borderRadius: BorderRadius.circular(2),
                        boxShadow: [
                          BoxShadow(
                            color: Warna.aksen.withOpacity(0.7),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mk = dataMataKuliah[_pilihan];
    return HalamanBorneo(
      judul: 'Scan QR Presensi',
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Pilih mata kuliah', style: Tema.judul(16)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < dataMataKuliah.length; i++)
                ChoiceChip(
                  label: Text(dataMataKuliah[i].kode,
                      style: Tema.isi(12.5,
                          warna: i == _pilihan ? Colors.white : Warna.teks,
                          tebal: FontWeight.w800)),
                  selected: i == _pilihan,
                  showCheckmark: false,
                  selectedColor: Warna.primer,
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                  onSelected: _status == 1
                      ? null
                      : (_) => setState(() {
                            _pilihan = i;
                            _status = 0;
                          }),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(mk.nama, style: Tema.isi(14, warna: Warna.teksAbu)),
          const SizedBox(height: 24),
          _bingkai(),
          const SizedBox(height: 22),
          if (_status == 2)
            KartuBorneo(
              child: Row(
                children: [
                  const Icon(Icons.verified_rounded,
                      color: Warna.sekunder, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Presensi ${mk.nama} tercatat pukul $_jamCatat.',
                      style: Tema.isi(14.5, tebal: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _status == 1
                  ? null
                  : (_status == 2 ? () => Navigator.of(context).pop() : _pindai),
              icon: Icon(_status == 2
                  ? Icons.check_rounded
                  : Icons.qr_code_scanner_rounded),
              label: Text(
                _status == 1
                    ? 'Memindai...'
                    : (_status == 2 ? 'Selesai' : 'Pindai QR'),
                style: Tema.judul(15, warna: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Warna.primer,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
