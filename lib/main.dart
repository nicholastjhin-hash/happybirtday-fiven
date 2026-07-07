import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MinionBirthdayApp());
}

class MinionBirthdayApp extends StatelessWidget {
  const MinionBirthdayApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HBD Fiven Halawa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: const Color(0xFFFCE14B), // Perbaikan warna hex
      ),
      home: const PasswordScreen(),
    );
  }
}

// --- HALAMAN 1: INPUT PASSWORD ---
class PasswordScreen extends StatefulWidget {
  const PasswordScreen({Key? key}) : super(key: key);

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _passwordController = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _bounceAnimation;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState(); // Perbaikan pemanggilan super
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(begin: 0, end: -15).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _verifyPassword() {
    if (_passwordController.text == '0707') {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const BirthdayScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return ScaleTransition(
              scale: Tween<double>(begin: 0.0, end: 1.0).animate( // Perbaikan dari AlignmentTween ke Tween<double>
                CurvedAnimation(parent: animation, curve: Curves.elasticOut),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    } else {
      setState(() {
        _errorMessage = 'Bukan password-nya! Pispooo (Salah)! ❌';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCE14B),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _bounceAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _bounceAnimation.value),
                    child: child,
                  );
                },
                child: CustomPaint(
                  size: const Size(160, 100),
                  painter: MinionEyesPainter(),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Bello! Masukkan Password untuk Membuka Kejutan:',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E438A),
                  fontFamily: 'sans-serif',
                ),
              ),
              const SizedBox(height: 20),
              // Input Field Password
              Container(
                constraints: const BoxConstraints(maxWidth: 250), // Perbaikan dari maxWidth langsung ke BoxConstraints
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 5),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: '••••',
                    hintStyle: TextStyle(color: Colors.grey, letterSpacing: 5),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              if (_errorMessage.isNotEmpty) ...[
                const SizedBox(height: 15),
                Text(
                  _errorMessage,
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: _verifyPassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E438A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 5,
                ),
                child: const Text('Buka 🎁', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- HALAMAN 2: UCAPAN ULANG TAHUN ---
class BirthdayScreen extends StatefulWidget {
  const BirthdayScreen({Key? key}) : super(key: key);

  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen> with TickerProviderStateMixin {
  late AnimationController _partyController;
  final List<ConfettiParticle> _confetti = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _partyController = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
    _partyController.addListener(() {
      if (_confetti.length < 60) {
        _confetti.add(ConfettiParticle(
          x: _random.nextDouble() * 400,
          y: -10,
          color: Colors.primaries[_random.nextInt(Colors.primaries.length)],
          radius: _random.nextDouble() * 6 + 4,
          speed: _random.nextDouble() * 3 + 2,
        ));
      }
      setState(() {
        for (var p in _confetti) {
          p.y += p.speed;
        }
        _confetti.removeWhere((p) => p.y > 900);
      });
    });
  }

  @override
  void dispose() {
    _partyController.dispose();
    super.dispose();
  }

  void _showGiftDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          backgroundColor: const Color(0xFFFCE14B),
          title: const Text('🍌 Popaye!! 🍌', style: TextStyle(color: Color(0xFF1E438A), fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFF1E438A), width: 3),
                  ),
                  child: const Text(
                    'Halo Fiven Halawa!\n\nSelamat ulang tahun Cece! Semoga di usia yang baru ini kamu selalu diberikan kesehatan, kebahagiaan, kemudahan dalam segala urusan, dan rezeki yang melimpah. Tetap jadi orang baik dan ceria seperti Minion ya! Let\'s go sukses bareng!\n\nTululiloo ti amo!! 🥳🎂🎈',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600, color: Colors.black87), // Perbaikan FontWeight
                  ),
                ),
                const SizedBox(height: 20),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Dari Sahabatmu,\n— Nico Ganteng 😎',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1E438A)),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup (Tank Yu!)', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E438A))),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Baju Overalls Biru Minion di bagian bawah
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.35,
              decoration: const BoxDecoration(
                color: Color(0xFF1E438A),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              ),
              child: const Center(
                child: Opacity(
                  opacity: 0.15,
                  child: Icon(Icons.sentiment_very_satisfied, size: 150, color: Colors.white),
                ),
              ),
            ),
          ),
          // Gambar Confetti Custom
          ..._confetti.map((p) => Positioned(
            left: p.x,
            top: p.y,
            child: CircleAvatar(radius: p.radius, backgroundColor: p.color),
          )),
          // Konten Utama Ucapan
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  CustomPaint(
                    size: const Size(180, 100),
                    painter: MinionEyesPainter(),
                  ),
                  const SizedBox(height: 30),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0.5, end: 1.0),
                    duration: const Duration(seconds: 1),
                    curve: Curves.elasticOut,
                    builder: (context, value, child) {
                      return Transform.scale(scale: value, child: child);
                    },
                    child: Column(
                      children: const [
                        Text(
                          'HAPPY BIRTHDAY 🎉',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900, // Perbaikan FontWeight.black
                            color: Color(0xFF1E438A),
                            shadows: [Shadow(color: Colors.white, blurRadius: 2, offset: Offset(2, 2))],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Fiven Halawa',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            backgroundColor: Color(0xFF1E438A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                  // Tombol Hadiah Interaktif (Perbaikan Sintaks)
                  ElevatedButton(
                    onPressed: _showGiftDialog,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                        side: const BorderSide(color: Colors.white, width: 3),
                      ),
                      elevation: 10,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.card_giftcard, size: 30, color: Colors.white),
                        SizedBox(width: 15),
                        Text(
                          'BUKA HADIAH 🎁',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Created with 💛 by Nico Ganteng',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- CANVAS UNTUK MENGGAMBAR MATA MINION SECARA VECTOR ---
class MinionEyesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const double eyeRadius = 30;

    final strapPaint = Paint()..color = Colors.black87..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, center.dy - 10, size.width, 20), strapPaint);

    final leftEyeCenter = Offset(center.dx - 32, center.dy);
    final rightEyeCenter = Offset(center.dx + 32, center.dy);

    final framePaint = Paint()..color = Colors.grey..style = PaintingStyle.fill;
    final whitePaint = Paint()..color = Colors.white..style = PaintingStyle.fill;
    final pupilPaint = Paint()..color = const Color(0xFF6A3B16)..style = PaintingStyle.fill;
    final innerPupilPaint = Paint()..color = Colors.black..style = PaintingStyle.fill;
    final shinePaint = Paint()..color = Colors.white..style = PaintingStyle.fill;

    canvas.drawCircle(leftEyeCenter, eyeRadius + 6, framePaint);
    canvas.drawCircle(rightEyeCenter, eyeRadius + 6, framePaint);

    canvas.drawCircle(leftEyeCenter, eyeRadius, whitePaint);
    canvas.drawCircle(rightEyeCenter, eyeRadius, whitePaint);

    canvas.drawCircle(Offset(leftEyeCenter.dx + 2, leftEyeCenter.dy), 14, pupilPaint);
    canvas.drawCircle(Offset(rightEyeCenter.dx - 2, rightEyeCenter.dy), 14, pupilPaint);

    canvas.drawCircle(Offset(leftEyeCenter.dx + 2, leftEyeCenter.dy), 8, innerPupilPaint);
    canvas.drawCircle(Offset(rightEyeCenter.dx - 2, rightEyeCenter.dy), 8, innerPupilPaint);

    canvas.drawCircle(Offset(leftEyeCenter.dx - 2, leftEyeCenter.dy - 4), 3, shinePaint);
    canvas.drawCircle(Offset(rightEyeCenter.dx - 6, rightEyeCenter.dy - 4), 3, shinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// --- KELAS MODEL CONFETTI ---
class ConfettiParticle {
  double x;
  double y;
  Color color;
  double radius;
  double speed;

  ConfettiParticle({required this.x, required this.y, required this.color, required this.radius, required this.speed});
}