import 'package:flutter/material.dart';

void main() {
  runApp(const MyBioApp());
}

// ============================================================
// ZONA 1: MODEL DATA (OOP)
// ============================================================

class ProfilDiri {
  final String nama;
  final String julukan;
  final String bio;
  final String fotoUrl;
  final List<String> daftarHobi;
  final String asalKota;

  const ProfilDiri({
    required this.nama,
    required this.julukan,
    required this.bio,
    required this.fotoUrl,
    required this.daftarHobi,
    required this.asalKota,
  });
}

// ============================================================
// APLIKASI
// ============================================================

class MyBioApp extends StatelessWidget {
  const MyBioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Bio & Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF455A64),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F3),
        fontFamily: 'Roboto',
      ),
      home: const HalamanUtama(),
    );
  }
}

// ============================================================
// HALAMAN UTAMA
// ============================================================

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // Data pribadi berdasarkan PDF Personal Presentation.
  final ProfilDiri dataSaya = const ProfilDiri(
    nama: 'Dion Nalendra',
    julukan: 'Mahasiswa TRPL | Junior Software Engineer',
    bio:
        'Saya berasal dari Klaten dan sedang menempuh pendidikan di '
        'Politeknik Negeri Cilacap. Saya tertarik pada pengembangan '
        'perangkat lunak, khususnya mobile development. Saya senang '
        'mempelajari teknologi baru, mencari informasi, dan memecahkan '
        'masalah. Saat ini saya terus mengembangkan kemampuan agar dapat '
        'membangun aplikasi yang bermanfaat dan bekerja dengan baik dalam tim.',
    fotoUrl:
        'https://api.dicebear.com/9.x/initials/png?seed=Dion%20Nalendra&backgroundColor=263238&textColor=ffffff',
    daftarHobi: [
      'Mobile Development',
      'Flutter',
      'Kotlin',
      'UI & Desain Aplikasi',
      'Problem Solving',
    ],
    asalKota: 'Klaten',
  );

  // Variabel state untuk interaksi.
  int jumlahApresiasi = 0;
  bool isAvailable = true;
  bool tampilkanPesan = false;

  @override
  Widget build(BuildContext context) {
    final warnaUtama = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Bio & Portfolio',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header / identitas utama.
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF202A30),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'PERSONAL PORTFOLIO',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.65),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  CircleAvatar(
                    radius: 54,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: Image.network(
                        dataSaya.fotoUrl,
                        width: 104,
                        height: 104,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const CircleAvatar(
                            radius: 52,
                            backgroundColor: Color(0xFF455A64),
                            child: Text(
                              'DN',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    dataSaya.nama,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dataSaya.julukan,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Badge status interaktif.
                  ActionChip(
                    avatar: Icon(
                      Icons.circle,
                      size: 12,
                      color: isAvailable
                          ? Colors.lightGreenAccent
                          : Colors.orangeAccent,
                    ),
                    label: Text(
                      isAvailable
                          ? 'Siap Berkolaborasi'
                          : 'Sedang Fokus Belajar',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    backgroundColor: const Color(0xFF35434B),
                    side: BorderSide.none,
                    onPressed: () {
                      setState(() {
                        isAvailable = !isAvailable;
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                  Text(
                    dataSaya.bio,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.85),
                      height: 1.6,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Informasi tambahan dari properti OOP baru.
            _buildSectionTitle('Tentang Saya', '01'),
            const SizedBox(height: 12),
            _buildInfoCard(
              icon: Icons.location_on_outlined,
              title: 'Asal Daerah',
              value: dataSaya.asalKota,
            ),
            const SizedBox(height: 10),
            _buildInfoCard(
              icon: Icons.school_outlined,
              title: 'Pendidikan',
              value:
                  'Politeknik Negeri Cilacap\nTeknologi Rekayasa Perangkat Lunak — TRPL 1A',
            ),

            const SizedBox(height: 24),

            // Daftar minat dan kemampuan.
            _buildSectionTitle('Minat & Kemampuan', '02'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: _cardDecoration(),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: dataSaya.daftarHobi.map((item) {
                  return Chip(
                    avatar: const Icon(Icons.code, size: 16),
                    label: Text(item),
                    backgroundColor: const Color(0xFFE8ECEE),
                    side: BorderSide.none,
                    labelStyle: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            // Pengalaman dan perjalanan belajar.
            _buildSectionTitle('Pengalaman & Perjalanan', '03'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: _cardDecoration(),
              child: Column(
                children: const [
                  _TimelineItem(
                    title: 'Pendidikan saat ini',
                    subtitle: 'Politeknik Negeri Cilacap · 2026–Sekarang',
                    description:
                        'Menempuh pendidikan pada program studi Teknologi Rekayasa Perangkat Lunak.',
                    isLast: false,
                  ),
                  _TimelineItem(
                    title: 'Pengalaman organisasi',
                    subtitle: 'Organisasi pemuda-pemudi',
                    description:
                        'Aktif mengikuti kegiatan organisasi di lingkungan desa dan kelurahan.',
                    isLast: false,
                  ),
                  _TimelineItem(
                    title: 'Pengalaman membuat karya',
                    subtitle: 'Website sederhana dengan HTML',
                    description:
                        'Pernah mencoba membuat website sederhana yang dijalankan secara lokal (localhost).',
                    isLast: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ZONA 4: AREA KREATIF MANDIRI.
            _buildSectionTitle('Hubungi & Kenali Saya', '04'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: _cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mari terhubung',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Saya terbuka untuk belajar, berdiskusi, dan berkolaborasi.',
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                  const Divider(height: 28),
                  const _ContactRow(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: 'dion1nalendra@gmail.com',
                  ),
                  const SizedBox(height: 14),
                  const _ContactRow(
                    icon: Icons.camera_alt_outlined,
                    label: 'Instagram',
                    value: '@dlendraaa',
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          tampilkanPesan = !tampilkanPesan;
                        });
                      },
                      icon: Icon(
                        tampilkanPesan
                            ? Icons.visibility_off_outlined
                            : Icons.lightbulb_outline,
                      ),
                      label: Text(
                        tampilkanPesan
                            ? 'Sembunyikan motivasi'
                            : 'Lihat motivasi saya',
                      ),
                    ),
                  ),
                  if (tampilkanPesan) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8ECEE),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        '“Dari junior software engineer menjadi senior '
                        'software engineer, dari yang awalnya belum bisa '
                        'menjadi seorang ahli.”',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          height: 1.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Tombol apresiasi dengan setState().
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: warnaUtama,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Text(
                    'Apresiasi Portfolio Ini',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Terima kasih sudah melihat portfolio saya.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        jumlahApresiasi++;
                      });
                    },
                    icon: const Icon(Icons.thumb_up_alt_outlined),
                    label: Text('Beri Apresiasi ($jumlahApresiasi)'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: warnaUtama,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Text(
              'Dibuat dengan Flutter · Dion Nalendra',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.035),
          blurRadius: 14,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, String number) {
    return Row(
      children: [
        Text(
          number,
          style: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF202A30),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF455A64)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    height: 1.5,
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

// ============================================================
// WIDGET PENDUKUNG
// ============================================================

class _TimelineItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final bool isLast;

  const _TimelineItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF455A64),
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: const Color(0xFFD5DADD),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF455A64),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 12,
                      height: 1.5,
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

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF455A64), size: 21),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 2),
              SelectableText(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
