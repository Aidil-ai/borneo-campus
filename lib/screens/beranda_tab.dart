import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';
import 'menu_router.dart';
import 'notifikasi_screen.dart';
import 'pencarian_screen.dart';
import 'semua_menu_screen.dart';
import 'tugas_screen.dart';

class BerandaTab extends StatefulWidget {
  const BerandaTab({super.key});

  @override
  State<BerandaTab> createState() => _BerandaTabState();
}

class _BerandaTabState extends State<BerandaTab> {
  static const _lengkung = BorderRadius.only(
    bottomLeft: Radius.circular(44),
    bottomRight: Radius.circular(12),
  );

  // Buka halaman lalu segarkan Beranda (tugas/notifikasi bisa berubah).
  Future<void> _buka(Widget halaman) async {
    await buka(context, halaman);
    if (mounted) setState(() {});
  }

  String _sapaan() {
    final jam = DateTime.now().hour;
    if (jam < 11) return 'Selamat pagi';
    if (jam < 15) return 'Selamat siang';
    if (jam < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  Widget _angka(String nilai, String label) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(nilai, style: Tema.judul(26, warna: Colors.white)),
          const SizedBox(height: 2),
          Text(label, style: Tema.isi(12, warna: Colors.white70)),
        ],
      ),
    );
  }

  Widget _header() {
    final baru = dataNotifikasi.where((n) => n.baru).length;
    return Container(
      decoration: const BoxDecoration(
        color: Warna.primer,
        borderRadius: _lengkung,
      ),
      child: ClipRRect(
        borderRadius: _lengkung,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: MotifPainter(Colors.white.withOpacity(0.06)),
              ),
            ),
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const LogoBorneo(ukuran: 42, terang: true),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(Profil.namaApp,
                              style: Tema.judul(18, warna: Colors.white)),
                        ),
                        GestureDetector(
                          onTap: () => _buka(const PencarianScreen()),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.14),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.search_rounded,
                                color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Ikon lonceng + lencana jumlah notifikasi baru
                        GestureDetector(
                          onTap: () => _buka(const NotifikasiScreen()),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.14),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.notifications_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              if (baru > 0)
                                Positioned(
                                  right: -2,
                                  top: -2,
                                  child: Container(
                                    padding: const EdgeInsets.all(5),
                                    decoration: const BoxDecoration(
                                      color: Warna.aksen,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text('$baru',
                                        style: Tema.judul(10,
                                            warna: Warna.primer)),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text('${_sapaan()},',
                        style: Tema.isi(15, warna: Colors.white70)),
                    const SizedBox(height: 2),
                    Text(Profil.panggilan,
                        style: Tema.judul(32, warna: Colors.white)),
                    const SizedBox(height: 18),

                    // Kartu "Akademik Saya"
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: Tema.radiusKartu,
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Akademik Saya',
                              style: Tema.judul(16, warna: Warna.aksen)),
                          const SizedBox(height: 2),
                          Text(
                            '${Profil.semester} berjalan, TA ${Profil.tahunAkademik}',
                            style: Tema.isi(13, warna: Colors.white70),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              _angka('$totalSks', 'SKS'),
                              _angka('${dataMataKuliah.length}', 'Mata kuliah'),
                              _angka(format2(hitungIps()), 'IPS'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuMenu(MenuAkademik m) {
    return KartuBorneo(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      onTap: () => _buka(halamanMenu(m.judul)),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: m.warna,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(m.ikon, color: Colors.white, size: 21),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(m.judul,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Tema.judul(12.5)),
          ),
        ],
      ),
    );
  }

  // Widget tambahan 1: kuliah hari ini
  Widget _kuliahHariIni() {
    final idx = DateTime.now().weekday - 1;
    final sesi = idx < daftarHari.length
        ? dataJadwal[daftarHari[idx]]!
        : const <SesiKuliah>[];
    return KartuBorneo(
      onTap: () => _buka(halamanMenu('Jadwal')),
      child: sesi.isEmpty
          ? Row(
              children: [
                const Icon(Icons.weekend_rounded, color: Warna.sekunder),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Tidak ada kuliah hari ini. Waktunya mengerjakan tugas.',
                      style: Tema.isi(14)),
                ),
              ],
            )
          : Column(
              children: [
                for (final s in sesi)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 56,
                          child: Text(s.jam.split(' - ').first,
                              style: Tema.judul(14)),
                        ),
                        Container(
                          width: 4,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Warna.aksen,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.mk.nama,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Tema.judul(14)),
                              Text('Ruang ${s.ruang}, sampai ${s.jam.split(' - ').last}',
                                  style: Tema.isi(12, warna: Warna.teksAbu)),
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

  // Widget tambahan 2: tugas terdekat
  Widget _tugasTerdekat() {
    final belum = dataTugas.where((t) => !t.selesai).take(2).toList();
    return KartuBorneo(
      onTap: () => _buka(const TugasScreen()),
      child: belum.isEmpty
          ? Row(
              children: [
                const Icon(Icons.task_alt_rounded, color: Warna.sekunder),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Semua tugas sudah selesai. Kerja bagus!',
                      style: Tema.isi(14)),
                ),
              ],
            )
          : Column(
              children: [
                for (final t in belum)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        const Icon(Icons.radio_button_unchecked_rounded,
                            color: Warna.kuningTua, size: 22),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.judul,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Tema.judul(14)),
                              Text('Tenggat ${t.tenggat}, ${t.labelSisa}',
                                  style: Tema.isi(12, warna: Warna.teksAbu)),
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

  Widget _motivasi() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Warna.aksen,
        borderRadius: Tema.radiusKartu,
      ),
      child: ClipRRect(
        borderRadius: Tema.radiusKartu,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: MotifPainter(Warna.primer.withOpacity(0.10)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.eco_rounded, color: Warna.primer, size: 34),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tetap Semangat!',
                            style: Tema.judul(16, warna: Warna.primer)),
                        const SizedBox(height: 4),
                        Text(
                          'Seperti pohon di hutan Borneo, tumbuh sedikit demi sedikit tapi akarnya kuat.',
                          style: Tema.isi(13, warna: Warna.primer),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _header(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              JudulBagian(
                'Menu Akademik',
                aksi: TextButton(
                  onPressed: () => _buka(const SemuaMenuScreen()),
                  child: Text('Lihat semua',
                      style: Tema.isi(13,
                          warna: Warna.primer, tebal: FontWeight.w800)),
                ),
              ),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.4,
                children: [for (final m in dataMenu) _kartuMenu(m)],
              ),
              const SizedBox(height: 22),
              const JudulBagian('Kuliah hari ini'),
              _kuliahHariIni(),
              const SizedBox(height: 10),
              const JudulBagian('Tugas terdekat'),
              _tugasTerdekat(),
              const SizedBox(height: 10),
              _motivasi(),
            ],
          ),
        ),
      ],
    );
  }
}
