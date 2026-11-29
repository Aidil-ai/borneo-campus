import 'package:flutter/material.dart';

import '../data/data_app.dart';
import '../theme/tema.dart';
import '../widgets/komponen.dart';

class PesanTab extends StatefulWidget {
  const PesanTab({super.key});

  @override
  State<PesanTab> createState() => _PesanTabState();
}

class _PesanTabState extends State<PesanTab> {
  Future<void> _bukaChat(Percakapan p) async {
    p.belumDibaca = 0;
    await buka(context, ChatScreen(percakapan: p));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          Text('Pesan', style: Tema.judul(28)),
          const SizedBox(height: 4),
          Text('Percakapan dengan dosen dan teman kelas',
              style: Tema.isi(14, warna: Warna.teksAbu)),
          const SizedBox(height: 20),
          for (final p in dataPercakapan)
            KartuBorneo(
              onTap: () => _bukaChat(p),
              child: Row(
                children: [
                  AvatarInisial(p.nama, radius: 25),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.nama, style: Tema.judul(14.5)),
                        const SizedBox(height: 3),
                        Text(p.pesan.last.teks,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Tema.isi(13, warna: Warna.teksAbu)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(p.pesan.last.jam,
                          style: Tema.isi(12, warna: Warna.teksAbu)),
                      const SizedBox(height: 6),
                      if (p.belumDibaca > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Warna.aksen,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('${p.belumDibaca}',
                              style: Tema.judul(11, warna: Warna.primer)),
                        )
                      else
                        const SizedBox(height: 20),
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

class ChatScreen extends StatefulWidget {
  final Percakapan percakapan;
  const ChatScreen({super.key, required this.percakapan});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _isi = TextEditingController();

  @override
  void dispose() {
    _isi.dispose();
    super.dispose();
  }

  String _jam() {
    final n = DateTime.now();
    return '${n.hour.toString().padLeft(2, '0')}.${n.minute.toString().padLeft(2, '0')}';
  }

  void _kirim() {
    final teks = _isi.text.trim();
    if (teks.isEmpty) return;
    setState(() => widget.percakapan.pesan.add(Pesan(true, teks, _jam())));
    _isi.clear();

    // Balasan otomatis sederhana agar chat terasa hidup.
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() => widget.percakapan.pesan
          .add(Pesan(false, 'Baik, pesanmu sudah diterima.', _jam())));
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.percakapan;
    final lebarMaks = MediaQuery.of(context).size.width * 0.74;

    return HalamanBorneo(
      judul: p.nama,
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(16),
              itemCount: p.pesan.length,
              itemBuilder: (context, i) {
                final m = p.pesan[p.pesan.length - 1 - i];
                return Align(
                  alignment:
                      m.dariSaya ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: lebarMaks),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                    decoration: BoxDecoration(
                      color: m.dariSaya ? Warna.primer : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(m.dariSaya ? 18 : 4),
                        bottomRight: Radius.circular(m.dariSaya ? 4 : 18),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Warna.primer.withOpacity(0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(m.teks,
                              style: Tema.isi(14.5,
                                  warna:
                                      m.dariSaya ? Colors.white : Warna.teks)),
                        ),
                        const SizedBox(height: 3),
                        Text(m.jam,
                            style: Tema.isi(10.5,
                                warna: m.dariSaya
                                    ? Colors.white70
                                    : Warna.teksAbu)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _isi,
                      style: Tema.isi(15),
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _kirim(),
                      decoration: InputDecoration(
                        hintText: 'Tulis pesan',
                        hintStyle: Tema.isi(14, warna: Warna.teksAbu),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(26),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Material(
                    color: Warna.aksen,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: _kirim,
                      child: const Padding(
                        padding: EdgeInsets.all(13),
                        child: Icon(Icons.send_rounded, color: Warna.primer),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
