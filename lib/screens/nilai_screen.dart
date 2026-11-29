import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class NilaiScreen extends StatelessWidget {
  const NilaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ips = hitungIps();

    return HalamanBorneo(
      judul: 'Nilai',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // IPS dalam lingkaran progres + IPK
          KartuBorneo(
            child: Row(
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: ips / 4),
                  duration: const Duration(milliseconds: 900),
                  curve: Curves.easeOutCubic,
                  builder: (context, nilai, _) {
                    return SizedBox(
                      width: 108,
                      height: 108,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: nilai,
                            strokeWidth: 10,
                            backgroundColor: Warna.hijauMuda,
                            color: Warna.sekunder,
                          ),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(format2(ips),
                                    style: Tema.judul(24,
                                        warna: Warna.primer)),
                                Text('IPS',
                                    style: Tema.isi(12,
                                        warna: Warna.teksAbu)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('IPK ${format2(hitungIpk())}',
                          style: Tema.judul(20)),
                      const SizedBox(height: 4),
                      Text('Indeks prestasi kumulatif',
                          style: Tema.isi(12.5, warna: Warna.teksAbu)),
                      const SizedBox(height: 10),
                      Lencana('$totalSks SKS semester ini',
                          warna: Warna.kuningTua),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Grafik tren IPS per semester (fl_chart)
          const SizedBox(height: 6),
          const JudulBagian('Tren IPS per semester'),
          const KartuBorneo(
            padding: EdgeInsets.fromLTRB(8, 20, 20, 12),
            child: _GrafikTren(),
          ),

          // Grafik batang nilai per mata kuliah
          const SizedBox(height: 6),
          const JudulBagian('Grafik nilai'),
          const KartuBorneo(
            padding: EdgeInsets.fromLTRB(8, 20, 16, 12),
            child: _GrafikBatang(),
          ),

          // Daftar nilai
          const SizedBox(height: 6),
          const JudulBagian('Nilai per mata kuliah'),
          for (final m in dataMataKuliah)
            KartuBorneo(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.nama, style: Tema.judul(14)),
                        const SizedBox(height: 3),
                        Text('${m.sks} SKS, nilai angka ${m.angka}',
                            style: Tema.isi(12.5, warna: Warna.teksAbu)),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: m.angka / 100,
                            minHeight: 7,
                            backgroundColor: Warna.hijauMuda,
                            color: Warna.sekunder,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Warna.aksen,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: Text(m.huruf,
                        style: Tema.judul(18, warna: Warna.primer)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Grafik garis IPS semester 1 sampai semester berjalan memakai fl_chart.
class _GrafikTren extends StatelessWidget {
  const _GrafikTren();

  @override
  Widget build(BuildContext context) {
    final nilai = [...ipsSebelumnya, hitungIps()];
    final titik = [
      for (var i = 0; i < nilai.length; i++) FlSpot(i.toDouble(), nilai[i]),
    ];

    return SizedBox(
      height: 190,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (nilai.length - 1).toDouble(),
          minY: 3.0,
          maxY: 4.0,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 0.25,
            getDrawingHorizontalLine: (v) =>
                FlLine(color: Warna.garis, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            topTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: 0.25,
                getTitlesWidget: (v, meta) => Text(format2(v),
                    style: Tema.isi(10.5, warna: Warna.teksAbu)),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (v, meta) => Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('S${v.toInt() + 1}',
                      style: Tema.isi(11, tebal: FontWeight.w800)),
                ),
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: titik,
              isCurved: true,
              color: Warna.primer,
              barWidth: 4,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: Warna.sekunder.withOpacity(0.18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Grafik batang nilai angka tiap mata kuliah memakai fl_chart (BarChart).
class _GrafikBatang extends StatelessWidget {
  const _GrafikBatang();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: 100,
          alignment: BarChartAlignment.spaceAround,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 25,
            getDrawingHorizontalLine: (v) =>
                FlLine(color: Warna.garis, strokeWidth: 1),
          ),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final m = dataMataKuliah[group.x];
                return BarTooltipItem(
                  '${m.nama}\n${m.angka} (${m.huruf})',
                  Tema.isi(12, warna: Colors.white, tebal: FontWeight.w700),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 34,
                interval: 25,
                getTitlesWidget: (v, meta) => Text('${v.toInt()}',
                    style: Tema.isi(10.5, warna: Warna.teksAbu)),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (v, meta) => Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    dataMataKuliah[v.toInt()].kode.replaceAll('TI ', ''),
                    style: Tema.isi(11, tebal: FontWeight.w800),
                  ),
                ),
              ),
            ),
          ),
          barGroups: [
            for (var i = 0; i < dataMataKuliah.length; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: dataMataKuliah[i].angka.toDouble(),
                    width: 22,
                    color: dataMataKuliah[i].angka >= 85
                        ? Warna.primer
                        : Warna.sekunder,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
