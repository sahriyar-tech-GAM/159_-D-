
import 'dart:math';
import 'package:flutter/material.dart';


class WatercolorBackground extends StatelessWidget {
  final Widget child;

  // ✏️ EDIT HERE ──────────────────────────────────
  static const bool useImage = true;
  static const String imagePath = 'assets/images/bg_image1.png';
  // ────────────────────────────────────────────────

  const WatercolorBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        
        if (useImage)
          Positioned.fill(
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Auto fallback to painted background if image is missing
                return _PaintedBackground();
              },
            ),
          )
        else
          Positioned.fill(child: _PaintedBackground()),

        CustomPaint(
          size: Size.infinite,
          painter: _SplatterPainter(),
        ),

     
        CustomPaint(
          size: Size.infinite,
          painter: _WavyLinesPainter(),
        ),

        // Screen content
        child,
      ],
    );
  }
}

class _PaintedBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF9B8EC4), Color(0xFF7B68B5), Color(0xFF8B7EC8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        CustomPaint(
          size: Size.infinite,
          painter: _WatercolorPainter(),
        ),
      ],
    );
  }
}

class _WatercolorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    // ignore: deprecated_member_use
    paint.color = const Color(0xFFB8A8E0).withOpacity(0.35);
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.75, size.height * 0.12), width: size.width * 0.6, height: size.height * 0.22), paint);
    // ignore: deprecated_member_use
    paint.color = const Color(0xFF6A5AA0).withOpacity(0.3);
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.35, size.height * 0.45), width: size.width * 0.75, height: size.height * 0.35), paint);
    // ignore: deprecated_member_use
    paint.color = const Color(0xFFB0A0D8).withOpacity(0.28);
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.2, size.height * 0.78), width: size.width * 0.55, height: size.height * 0.25), paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SplatterPainter extends CustomPainter {
  final _dots = const [
    [0.15, 0.08, 0.008],[0.55, 0.04, 0.006],[0.70, 0.10, 0.005],
    [0.30, 0.13, 0.007],[0.82, 0.18, 0.004],[0.10, 0.22, 0.005],
    [0.65, 0.22, 0.006],[0.45, 0.28, 0.004],[0.25, 0.35, 0.005],
    [0.80, 0.38, 0.007],[0.50, 0.50, 0.004],[0.18, 0.55, 0.006],
    [0.72, 0.60, 0.005],[0.38, 0.68, 0.007],[0.88, 0.72, 0.004],
    [0.12, 0.80, 0.006],[0.60, 0.85, 0.005],[0.35, 0.92, 0.007],
    [0.78, 0.90, 0.006],[0.22, 0.95, 0.004],[0.50, 0.75, 0.008],
    [0.90, 0.50, 0.005],[0.05, 0.60, 0.006],
  ];
  @override
  void paint(Canvas canvas, Size size) {
    // ignore: deprecated_member_use
    final paint = Paint()..color = const Color(0xFF4A2E8C).withOpacity(0.55)..style = PaintingStyle.fill;
    for (final d in _dots) {
      canvas.drawCircle(Offset(size.width * d[0], size.height * d[1]), size.width * d[2], paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WavyLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // ignore: deprecated_member_use
    final paint = Paint()..color = const Color(0xFF4A2E8C).withOpacity(0.45)..style = PaintingStyle.stroke..strokeWidth = 1.2;
    for (int i = 0; i < 8; i++) {
      final path = Path();
      final offsetX = -size.width * 0.25 + i * 12.0;
      path.moveTo(offsetX, size.height * 0.30);
      for (double y = size.height * 0.30; y < size.height * 0.85; y += 10) {
        path.lineTo(offsetX + 18 * sin((y - size.height * 0.30) / 30), y);
      }
      canvas.drawPath(path, paint);
    }
    for (int i = 0; i < 8; i++) {
      final path = Path();
      final offsetX = size.width + size.width * 0.18 - i * 12.0;
      path.moveTo(offsetX, size.height * 0.20);
      for (double y = size.height * 0.20; y < size.height * 0.75; y += 10) {
        path.lineTo(offsetX - 18 * sin((y - size.height * 0.20) / 30), y);
      }
      canvas.drawPath(path, paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// White bottom sheet with rounded top corners
class BottomSheet extends StatelessWidget {
  final Widget child;
  const BottomSheet({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: child,
    );
  }
}

/// Reusable rounded text input field
class AuthTextField extends StatelessWidget {
  final String hint;
  final bool obscure;
  final TextEditingController? controller;
  final TextInputType keyboardType;

  const AuthTextField({super.key, required this.hint, this.obscure = false, this.controller, this.keyboardType = TextInputType.text});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 15),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFDDDDDD), width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF7B5EA7), width: 2)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}

/// Purple primary button
class PurpleButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const PurpleButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF7B5EA7),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
      ),
    );
  }
}