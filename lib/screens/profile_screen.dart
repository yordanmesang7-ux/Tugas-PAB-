import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _name = 'Yordan Mesang';
  static const _nbi = '1462300062';
  static const _ig = '@yordanmesang'; // Ganti dengan IG kamu

  static const List<Map<String, dynamic>> _infoItems = [
    {
      'icon': Icons.badge_outlined,
      'label': 'NBI',
      'value': _nbi,
      'color': Color(0xFF1A237E),
      'bg': Color(0xFFF0F4FF),
    },
    {
      'icon': Icons.school_outlined,
      'label': 'Program Studi',
      'value': 'Teknik Informatika',
      'color': Color(0xFF0288D1),
      'bg': Color(0xFFE1F5FE),
    },
    {
      'icon': Icons.camera_alt_outlined,
      'label': 'Instagram',
      'value': _ig,
      'color': Color(0xFFE91E8C),
      'bg': Color(0xFFFCE4EC),
    },
    {
      'icon': Icons.book_outlined,
      'label': 'Mata Kuliah',
      'value': 'Pemrograman Aplikasi Bergerak',
      'color': Color(0xFF388E3C),
      'bg': Color(0xFFE8F5E9),
    },
  ];

  static const List<Map<String, dynamic>> _skills = [
    {'label': 'Flutter', 'level': 0.75, 'color': Color(0xFF42A5F5)},
    {'label': 'Dart', 'level': 0.70, 'color': Color(0xFF1A237E)},
    {'label': 'Mobile Dev', 'level': 0.65, 'color': Color(0xFF7B1FA2)},
    {'label': 'UI/UX Design', 'level': 0.60, 'color': Color(0xFFE91E8C)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildInfoCards(context),
            const SizedBox(height: 20),
            _buildSkillsSection(),
            const SizedBox(height: 20),
            _buildAboutSection(),
            const SizedBox(height: 20),
            _buildSocialButton(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D1257), Color(0xFF1A237E), Color(0xFF42A5F5)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 36),
          child: Column(
            children: [
              const Text('Profil Saya',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                  gradient: const LinearGradient(
                      colors: [Color(0xFF42A5F5), Color(0xFF1A237E)]),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 16,
                        offset: const Offset(0, 6))
                  ],
                ),
                child: const Icon(Icons.person_rounded,
                    size: 58, color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(_name,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('NBI · $_nbi',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt_outlined, color: Colors.white70, size: 15),
                  SizedBox(width: 6),
                  Text(_ig, style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatBadge(label: 'Foto', value: '10'),
                  Container(width: 1, height: 32, color: Colors.white24),
                  _StatBadge(label: 'Semester', value: '6'),
                  Container(width: 1, height: 32, color: Colors.white24),
                  _StatBadge(label: 'SKS', value: '120'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCards(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text('Informasi',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E))),
          ),
          ..._infoItems.map((item) => _InfoRow(
                item: item,
                onCopy: () {
                  Clipboard.setData(ClipboardData(text: item['value'] as String));
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('${item['label']} disalin!'),
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ));
                },
              )),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Keahlian',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E))),
            const SizedBox(height: 16),
            ..._skills.map((skill) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(skill['label'] as String,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w500, fontSize: 13)),
                          Text(
                              '${((skill['level'] as double) * 100).toInt()}%',
                              style: TextStyle(
                                  color: skill['color'] as Color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: skill['level'] as double,
                          backgroundColor: const Color(0xFFF0F4FF),
                          valueColor: AlwaysStoppedAnimation<Color>(
                              skill['color'] as Color),
                          minHeight: 8,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4))
          ],
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tentang Saya',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E))),
            SizedBox(height: 12),
            Text(
              'Halo! Saya Yordan Mesang, mahasiswa Teknik Informatika '
              'yang memiliki passion di bidang pengembangan aplikasi mobile. '
              'Saya sedang mempelajari Flutter untuk membuat aplikasi Android '
              'dan iOS yang modern dan user-friendly.\n\n'
              'Aplikasi ini dibuat sebagai bagian dari tugas praktikum '
              'Pemrograman Aplikasi Bergerak (PAB).',
              style: TextStyle(fontSize: 13, color: Colors.black54, height: 1.7),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ElevatedButton.icon(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text('Instagram: @yordanmesang'),
            backgroundColor: const Color(0xFFE91E8C),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ));
        },
        icon: const Icon(Icons.camera_alt_rounded),
        label: const Text('Kunjungi Instagram'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE91E8C),
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final String value;
  const _StatBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onCopy;
  const _InfoRow({required this.item, required this.onCopy});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: item['bg'] as Color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item['icon'] as IconData,
                color: item['color'] as Color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['label'] as String,
                    style: const TextStyle(fontSize: 11, color: Colors.grey)),
                Text(item['value'] as String,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color(0xFF1A1A2E))),
              ],
            ),
          ),
          GestureDetector(
            onTap: onCopy,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: item['bg'] as Color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.copy_outlined,
                  size: 16, color: item['color'] as Color),
            ),
          ),
        ],
      ),
    );
  }
}