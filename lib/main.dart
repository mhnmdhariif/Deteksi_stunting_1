import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  List<CameraDescription> cams = [];
  try {
    cams = await availableCameras();
  } catch (e) {
    debugPrint('Camera init failed: $e');
  }

  runApp(AppRoot(cameras: cams));
}

class AppRoot extends StatelessWidget {
  final List<CameraDescription> cameras;
  const AppRoot({super.key, required this.cameras});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stunting Detection',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB30017)), // merah seperti di desain
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      initialRoute: SplashScreen.route,
      routes: {
        SplashScreen.route: (_) => const SplashScreen(),
        WelcomeScreen.route: (_) => const WelcomeScreen(),
        LoginScreen.route: (_) => const LoginScreen(),
        RegisterScreen.route: (_) => const RegisterScreen(),
        CameraMeasureScreen.route: (_) => CameraMeasureScreen(cameras: cameras),
        ResultScreen.route: (_) => const ResultScreen(),
      },
    );
  }
}

/* -------------------------  SPLASH  ------------------------- */

class SplashScreen extends StatefulWidget {
  static const route = '/';
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) Navigator.pushReplacementNamed(context, WelcomeScreen.route);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB30017),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.health_and_safety, color: Colors.white, size: 96),
              const SizedBox(height: 16),
              Text('Stunting Detection',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Severe Indonesia Since 2045',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------------------------  WELCOME  ------------------------- */

class WelcomeScreen extends StatelessWidget {
  static const route = '/welcome';
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Text('Stunting Detection',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFECECEC),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Halo…', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text('Selamat datang di pendeteksi stunting',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54)),
                      const Spacer(),
                      FilledButton(
                        onPressed: () => Navigator.pushNamed(context, LoginScreen.route),
                        child: const Text('Masuk'),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () => Navigator.pushNamed(context, CameraMeasureScreen.route),
                        child: const Text('Mulai ukur baru'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------------------------  LOGIN  ------------------------- */

class LoginScreen extends StatefulWidget {
  static const route = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _showPass = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Masuk')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email address', prefixIcon: Icon(Icons.email)),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _pass,
            obscureText: !_showPass,
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(_showPass ? Icons.visibility_off : Icons.visibility),
                onPressed: () => setState(() => _showPass = !_showPass),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(onPressed: () {}, child: const Text('Lupa password?')),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => Navigator.pushReplacementNamed(context, CameraMeasureScreen.route),
            child: const Text('Sign In'),
          ),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.g_mobiledata_rounded, size: 32)),
            const SizedBox(width: 8),
            IconButton(onPressed: () {}, icon: const Icon(Icons.facebook, size: 28)),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Belum punya akun? '),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, RegisterScreen.route),
              child: const Text('Daftar', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ]),
        ],
      ),
    );
  }
}

/* -------------------------  REGISTER  ------------------------- */

class RegisterScreen extends StatefulWidget {
  static const route = '/register';
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool agree = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(controller: _name, decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.person))),
          const SizedBox(height: 12),
          TextField(controller: _phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Mobile number', prefixIcon: Icon(Icons.phone))),
          const SizedBox(height: 12),
          TextField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email address', prefixIcon: Icon(Icons.email))),
          const SizedBox(height: 12),
          TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock))),
          const SizedBox(height: 12),
          Row(children: [
            Checkbox(value: agree, onChanged: (v) => setState(() => agree = v ?? false)),
            const Expanded(child: Text('Saya menyetujui Terms & Conditions')),
          ]),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: agree ? () => Navigator.pushReplacementNamed(context, CameraMeasureScreen.route) : null,
            child: const Text('Sign Up'),
          ),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.g_mobiledata_rounded, size: 32)),
            const SizedBox(width: 8),
            IconButton(onPressed: () {}, icon: const Icon(Icons.facebook, size: 28)),
          ]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Sudah punya akun? '),
            GestureDetector(
              onTap: () => Navigator.pushReplacementNamed(context, LoginScreen.route),
              child: const Text('Masuk', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ]),
        ],
      ),
    );
  }
}

/* -------------------------  CAMERA + OVERLAY  ------------------------- */

class CameraMeasureScreen extends StatefulWidget {
  static const route = '/camera';
  final List<CameraDescription> cameras;
  const CameraMeasureScreen({super.key, required this.cameras});

  @override
  State<CameraMeasureScreen> createState() => _CameraMeasureScreenState();
}

class _CameraMeasureScreenState extends State<CameraMeasureScreen> {
  CameraController? _controller;
  Future<void>? _initFuture;

  @override
  void initState() {
    super.initState();
    if (widget.cameras.isEmpty) return;
    final back = widget.cameras.firstWhere(
          (c) => c.lensDirection == CameraLensDirection.back,
      orElse: () => widget.cameras.first,
    );
    _controller = CameraController(back, ResolutionPreset.high, enableAudio: false);
    _initFuture = _controller!.initialize();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  // Placeholder “deteksi”: hitung tinggi acak di range 85–105 cm hanya untuk demo.
  Future<void> _capture() async {
    if (_controller == null) return;
    await _initFuture;
    // ignore: unused_local_variable
    final file = await _controller!.takePicture(); // bisa kamu simpan jika perlu
    final fakeHeight = 95 + (DateTime.now().millisecond % 11) - 5; // 90..100 cm
    if (!mounted) return;
    Navigator.pushNamed(context, ResultScreen.route, arguments: ResultData(heightCm: fakeHeight.toDouble()));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cameras.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kamera')),
        body: const Center(
          child: Text(
            'Kamera tidak tersedia.\n'
                'Aktifkan kamera di AVD atau gunakan perangkat fisik.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            FutureBuilder(
              future: _initFuture,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.done) {
                  return CameraPreview(_controller!);
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
            // Overlay: indikator posisi & tick mark
            const _HumanOverlay(),
            // AppBar tip
            Positioned(
              top: 12,
              left: 12,
              right: 12,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.45), borderRadius: BorderRadius.circular(12)),
                  child: const Text(
                    'Posisikan anak lurus tegak • Cahaya cukup',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            // Tombol capture
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: _capture,
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.95),
                      border: Border.all(color: Colors.black54, width: 2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HumanOverlay extends StatelessWidget {
  const _HumanOverlay();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth;
          final h = c.maxHeight;
          return Stack(children: [
            // Siluet sederhana
            Positioned(
              left: w * 0.25,
              right: w * 0.25,
              top: h * 0.18,
              bottom: h * 0.25,
              child: CustomPaint(painter: _StickHumanPainter()),
            ),
            // Tick bar kanan (seperti di desain)
            Positioned(
              right: 16,
              top: h * 0.18,
              bottom: h * 0.25,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  5,
                      (_) => Container(width: 12, height: 2, color: Colors.white),
                ),
              ),
            ),
          ]);
        },
      ),
    );
  }
}

class _StickHumanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = Colors.white60..style = PaintingStyle.stroke..strokeWidth = 3;
    final centerX = size.width / 2;
    // kepala
    canvas.drawCircle(Offset(centerX, size.height * 0.15), size.width * 0.12, p);
    // badan
    canvas.drawLine(Offset(centerX, size.height * 0.27), Offset(centerX, size.height * 0.65), p);
    // tangan
    canvas.drawLine(Offset(centerX, size.height * 0.35), Offset(centerX - size.width * 0.25, size.height * 0.48), p);
    canvas.drawLine(Offset(centerX, size.height * 0.35), Offset(centerX + size.width * 0.25, size.height * 0.48), p);
    // kaki
    canvas.drawLine(Offset(centerX, size.height * 0.65), Offset(centerX - size.width * 0.2, size.height * 0.9), p);
    canvas.drawLine(Offset(centerX, size.height * 0.65), Offset(centerX + size.width * 0.2, size.height * 0.9), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/* -------------------------  RESULT  ------------------------- */

class ResultData {
  final double heightCm;
  const ResultData({required this.heightCm});
}

class ResultScreen extends StatelessWidget {
  static const route = '/result';
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as ResultData?;
    final height = args?.heightCm ?? 95.0;

    final status = _statusFromHeight(height);
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Deteksi')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: _StatusBar(value: status.progress)),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Tinggi: ${height.toStringAsFixed(1)} cm', style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text('Status: ${status.label}', style: TextStyle(color: status.color, fontWeight: FontWeight.w600)),
            ]),
          ]),
          const Spacer(),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.save_alt),
            label: const Text('Simpan Data'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pushReplacementNamed(context, CameraMeasureScreen.route),
            child: const Text('Ulangi Pengukuran'),
          ),
        ]),
      ),
    );
  }

  _RiskStatus _statusFromHeight(double h) {
    // MOCK: contoh batas (SAMPEL, ganti dengan kurva WHO/umur).
    if (h < 90) return _RiskStatus('Stunting', Colors.red, 0.1);
    if (h < 95) return _RiskStatus('Risiko Stunting', Colors.orange, 0.35);
    if (h < 105) return _RiskStatus('Normal', Colors.green, 0.75);
    return _RiskStatus('Tinggi', Colors.blue, 0.95);
  }
}

class _RiskStatus {
  final String label;
  final Color color;
  final double progress; // 0..1 untuk bar
  _RiskStatus(this.label, this.color, this.progress);
}

class _StatusBar extends StatelessWidget {
  final double value;
  const _StatusBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(children: [
          Row(children: const [
            Expanded(child: ColoredBox(color: Colors.red)),
            Expanded(child: ColoredBox(color: Colors.orange)),
            Expanded(child: ColoredBox(color: Colors.green)),
            Expanded(child: ColoredBox(color: Colors.blue)),
          ]),
          FractionallySizedBox(
            widthFactor: value.clamp(0, 1),
            child: ColoredBox(color: Colors.black.withOpacity(0.15)),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 2,
              color: Colors.black,
              margin: const EdgeInsets.symmetric(horizontal: 2),
            ),
          ),
        ]),
      ),
    );
  }
}
