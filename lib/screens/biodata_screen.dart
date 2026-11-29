import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class BiodataScreen extends StatelessWidget {
  const BiodataScreen({super.key});

  Widget _contohWarna(String nama, String hex, Color warna) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: warna,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Warna.garis),
            ),
          ),
          const SizedBox(height: 6),
          Text(nama, style: Tema.isi(12, tebal: FontWeight.w800)),
          Text(hex, style: Tema.isi(11.5, warna: Warna.teksAbu)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HalamanBorneo(
      judul: 'Biodata Aplikasi',
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(child: const FotoProfil(ukuran: 130)),
          const SizedBox(height: 14),
          Center(
            child: Text(Profil.namaLengkap,
                textAlign: TextAlign.center, style: Tema.judul(22)),
          ),
          const SizedBox(height: 18),
          const JudulBagian('Biodata mahasiswa'),
          KartuBorneo(
            child: Column(
              children: [
                BarisInfo('Nama lengkap', Profil.namaLengkap),
                BarisInfo('NIM', Profil.nim),
                BarisInfo('Program studi', Profil.prodi),
                BarisInfo('Kelas', Profil.kelas),
                BarisInfo('Kampus', Profil.kampus),
                BarisInfo('Email', Profil.email),
                BarisInfo('No. HP', Profil.hp),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const JudulBagian('Tentang aplikasi'),
          KartuBorneo(
            child: Column(
              children: [
                Row(
                  children: [
                    const LogoBorneo(ukuran: 56),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(Profil.namaApp, style: Tema.judul(18)),
                          const SizedBox(height: 2),
                          Text('Versi ${Profil.versi}',
                              style: Tema.isi(13, warna: Warna.teksAbu)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                BarisInfo('Framework', Profil.framework),
                BarisInfo('Mata kuliah', Profil.matkul),
                BarisInfo('Dosen pengampu', Profil.dosen),
                BarisInfo('Tahun akademik', Profil.tahunAkademik),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const JudulBagian('Tema warna'),
          KartuBorneo(
            child: Row(
              children: [
                _contohWarna('Primary', '#14532D', Warna.primer),
                const SizedBox(width: 10),
                _contohWarna('Secondary', '#4D9F5B', Warna.sekunder),
                const SizedBox(width: 10),
                _contohWarna('Accent', '#FACC15', Warna.aksen),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
