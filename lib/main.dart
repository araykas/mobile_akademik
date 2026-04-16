import 'package:flutter/material.dart';

void main() => runApp(const AkademikApp());

class AkademikApp extends StatelessWidget {
  const AkademikApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Akademik',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ─── 1. AppBar ───────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Selamat datang,',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
            ),
            Text(
              'Ahmad Fauzan',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.blue[300],
              child: const Text(
                'AF',
                style: TextStyle(color: Color(0xFF0D47A1)),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(72),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                _StatChip(value: '124', label: 'SKS Ditempuh'),
                const SizedBox(width: 10),
                _StatChip(value: 'Sem. 6', label: 'Semester Aktif'),
              ],
            ),
          ),
        ),
      ),

      // ─── 2. Body ─────────────────────────────────────────────────
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── 3. Kartu Informasi ─────────────────────────────
            const Text(
              'Ringkasan Akademik',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF37474F),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.grey.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _MataKuliahRow(
                                'Matematika Diskrit',
                                'A',
                                Colors.green,
                              ),
                              _MataKuliahRow(
                                'Basis Data Lanjut',
                                'A-',
                                Colors.blue,
                              ),
                              _MataKuliahRow(
                                'Pemrograman Web',
                                'B+',
                                Colors.amber,
                              ),
                            ],
                          ),
                        ),
                        _IpkCircle(ipk: '3.72'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Progress kelulusan',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                        Text(
                          '69%',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: 0.69,
                      backgroundColor: const Color(0xFFE8EAF6),
                      color: const Color(0xFF1565C0),
                      borderRadius: BorderRadius.circular(4),
                      minHeight: 6,
                    ),
                  ],
                ),
              ),
            ),

            // ─── 4. Baris Menu ──────────────────────────────────
            const SizedBox(height: 16),
            const Text(
              'Menu Utama',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF37474F),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MenuItem(icon: '📅', label: 'Jadwal', bg: Color(0xFFE3F2FD)),
                _MenuItem(icon: '📝', label: 'KRS', bg: Color(0xFFF3E5F5)),
                _MenuItem(
                  icon: '🎓',
                  label: 'Transkrip',
                  bg: Color(0xFFE8F5E9),
                ),
                _MenuItem(
                  icon: '📢',
                  label: 'Pengumuman',
                  bg: Color(0xFFFFF8E1),
                ),
              ],
            ),

            // ─── 5. Tombol Aksi ─────────────────────────────────
            const SizedBox(height: 16),
            const Text(
              'Aksi Cepat',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF37474F),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF1565C0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Ajukan KRS'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF1565C0)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Lihat Nilai'),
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

// ─── Widget Pembantu ──────────────────────────────────────────────

class _StatChip extends StatelessWidget {
  final String value, label;
  const _StatChip({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.white70),
          ),
        ],
      ),
    ),
  );
}

class _MataKuliahRow extends StatelessWidget {
  final String name, grade;
  final Color color;
  const _MataKuliahRow(this.name, this.grade, this.color);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          name,
          style: const TextStyle(fontSize: 12, color: Color(0xFF546E7A)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            grade,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color.lerp(color, Colors.black, 0.3) ?? color,
            ),
          ),
        ),
      ],
    ),
  );
}

class _IpkCircle extends StatelessWidget {
  final String ipk;
  const _IpkCircle({required this.ipk});
  @override
  Widget build(BuildContext context) => Container(
    width: 56,
    height: 56,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: const Color(0xFF1565C0), width: 2.5),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          ipk,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1565C0),
          ),
        ),
        const Text('IPK', style: TextStyle(fontSize: 9, color: Colors.grey)),
      ],
    ),
  );
}

class _MenuItem extends StatelessWidget {
  final String icon, label;
  final Color bg;
  const _MenuItem({required this.icon, required this.label, required this.bg});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () {},
    child: Container(
      width: 72,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(9),
            ),
            alignment: Alignment.center,
            child: Text(icon, style: const TextStyle(fontSize: 14)),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF546E7A),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}
