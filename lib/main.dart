import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioCardApp());
}

class PortfolioCardApp extends StatelessWidget {
  const PortfolioCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card',
      home: const Scaffold(
        backgroundColor: Color(0xFFF3F0EC),
        body: Center(
          child: ArtistProfileCard(
            fullName: 'Trần Phương Anh',
            roleTitle: 'UI/UX Designer & Flutter Learner',
            bio: 'Thiết kế giao diện gọn gàng, cân đối và kết nối mượt với lập trình.',
            assetPath: 'assets/pa.jpg',
          ),
        ),
      ),
    );
  }
}

class ArtistProfileCard extends StatelessWidget {
  const ArtistProfileCard({
    super.key,
    required this.fullName,
    required this.roleTitle,
    required this.bio,
    required this.assetPath,
  });

  final String fullName;
  final String roleTitle;
  final String bio;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F1E1B18),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 108,
            height: 108,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF2B59C3), width: 2),
            ),
            child: ClipOval(
              child: Image.asset(
                assetPath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: const Color(0xFFE5E7EB),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.person,
                    size: 44,
                    color: Colors.black54,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF141413),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            roleTitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2B59C3),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              bio,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.45,
                color: Color(0xFF4B5563),
              ),
            ),
          ),
        ],
      ),
    );
  }
}