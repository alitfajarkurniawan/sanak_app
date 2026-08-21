import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sanak_app/functions/appAudio.dart';
import 'package:sanak_app/functions/appSettings.dart';

class PengaturanPage extends StatefulWidget {
  const PengaturanPage({super.key});

  @override
  State<PengaturanPage> createState() => _PengaturanPageState();
}

class _PengaturanPageState extends State<PengaturanPage> {
  bool _soundEnabled = true;
  bool _isLoading = true;

  static const _background = Color(0xFFE8F4FF);
  static const _primary = Color(0xFF0C447C);
  static const _accent = Color(0xFF00A6A6);

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final soundEnabled = await AppSettings.isSoundEnabled();
    if (!mounted) return;
    setState(() {
      _soundEnabled = soundEnabled;
      _isLoading = false;
    });
  }

  Future<void> _updateSound(bool enabled) async {
    setState(() => _soundEnabled = enabled);
    await AppSettings.setSoundEnabled(enabled);
    if (!enabled) await AppAudio.stopAll();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(enabled ? 'Suara diaktifkan' : 'Suara dimatikan'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _resetSettings() async {
    await AppSettings.reset();
    if (!mounted) return;
    setState(() => _soundEnabled = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengaturan dikembalikan ke awal'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Pengaturan',
          style: GoogleFonts.baloo2(
            color: _primary,
            fontSize: 21,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Konfigurasi aplikasi',
                style: GoogleFonts.baloo2(
                  color: _primary,
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              // Text(
              //   'Atur pengalaman belajar SANAK sesuai kebutuhanmu.',
              //   style: GoogleFonts.fuzzyBubbles(
              //     color: const Color(0xFF456276),
              //     fontSize: 13,
              //   ),
              // ),
              const SizedBox(height: 24),
              _SettingSection(
                title: 'Suara dan musik',
                children: [
                  _SettingTile(
                    icon: _soundEnabled ? Icons.volume_up : Icons.volume_off,
                    iconColor: _accent,
                    title: 'Suara aplikasi',
                    subtitle:
                        _soundEnabled
                            ? 'Musik dan efek suara aktif'
                            : 'Semua suara aplikasi dimatikan',
                    trailing:
                        _isLoading
                            ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                            : Switch.adaptive(
                              value: _soundEnabled,
                              activeThumbColor: _accent,
                              onChanged: _updateSound,
                            ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              // _SettingSection(
              //   title: 'Data aplikasi',
              //   children: [
              //     _SettingTile(
              //       icon: Icons.refresh,
              //       iconColor: const Color(0xFFE07832),
              //       title: 'Kembalikan pengaturan',
              //       subtitle: 'Gunakan nilai pengaturan bawaan',
              //       trailing: IconButton(
              //         tooltip: 'Kembalikan pengaturan',
              //         onPressed: _resetSettings,
              //         icon: const Icon(Icons.chevron_right),
              //         color: _primary,
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            color: Color(0xFF5C7282),
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x160C447C),
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget trailing;

  const _SettingTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        backgroundColor: iconColor.withValues(alpha: 0.14),
        foregroundColor: iconColor,
        child: Icon(icon, size: 21),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(subtitle),
      ),
      trailing: trailing,
    );
  }
}
