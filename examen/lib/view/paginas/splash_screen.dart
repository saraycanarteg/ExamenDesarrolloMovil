import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../temas/esquema_color.dart';
import 'dart:math' show cos, sin;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _ctrl;
  late Animation<double> _rotacion;

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _rotacion = Tween<double>(
      begin: 0,
      end: 6.28319,
    ).animate(_ctrl);

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
        Navigator.pushReplacementNamed(context, '/lavado');
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF7A3A3F),
              ColoresApp.primario,
              Color(0xFFC4737A)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _rotacion,
                builder: (_, __) {
                  return Transform.rotate(
                    angle: _rotacion.value,
                    child: const LogoEstrella(),
                  );
                },
              ),

              const SizedBox(height: 30),

              const Text(
                'Saray Cañarte',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Flutter Dev',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 40),

              const CircularProgressIndicator(
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// ⭐ ESTRELLA (DENTRO DEL MISMO ARCHIVO)
//
class LogoEstrella extends StatelessWidget {
  const LogoEstrella({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 130,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.12),
        border: Border.all(
          color: Colors.white.withOpacity(0.25),
          width: 1.5,
        ),
      ),
      child: Center(
        child: CustomPaint(
          size: const Size(70, 70),
          painter: EstrellaPainter(),
        ),
      ),
    );
  }
}

class EstrellaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final r1 = size.width / 2;
    final r2 = size.width / 4.2;

    final path = Path();
    const puntas = 6;

    for (int i = 0; i < puntas * 2; i++) {
      final radio = i.isEven ? r1 : r2;
      final angulo = (i * 3.14159265 / puntas) - 3.14159265 / 2;

      final x = cx + radio * cos(angulo);
      final y = cy + radio * sin(angulo);

      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }

    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}