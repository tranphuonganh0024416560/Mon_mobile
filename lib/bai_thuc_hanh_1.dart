import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hồ sơ cá nhân',
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    const schoolBlue = Color(0xFF1E88E5);
    const appBarYellow = Color(0xFFF6E7B8);
    const backgroundBeige = Color(0xFFF8F1E3);

    return Scaffold(
      backgroundColor: backgroundBeige,
      appBar: AppBar(
        backgroundColor: appBarYellow,
        foregroundColor: const Color(0xFF3E3119),
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'Hồ sơ cá nhân',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(maxWidth: 360),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFDF7),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFEBD9B2)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF5C461B).withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 112,
                  height: 112,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFF3E5C2),
                    border: Border.all(color: const Color(0xFFE2C892), width: 2),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/pa.jpg',
                      width: 112,
                      height: 112,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.person,
                          size: 64,
                          color: Color(0xFF8A6A2B),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Trần Phương Anh',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2F2616),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'MSSV: 0024416560',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF5C4F38),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Lớp: ĐHCNTT24A-IT',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF5C4F38),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Khoa: Công nghệ và kỹ thuật',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF5C4F38),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Trường Đại học Đồng Tháp',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: schoolBlue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}