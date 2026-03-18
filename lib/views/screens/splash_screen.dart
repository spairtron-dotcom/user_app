import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:udayraj_app/views/screens/sign_in_screen.dart';

/// SalonMate — Figma splash (blue bg, white scissors + wordmark).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Color _brandBlue = Color(0xFF246BFD);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future<void>.delayed(const Duration(milliseconds: 2200), () {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (context) => const SignInScreen(),
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: SplashScreen._brandBlue,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: SplashScreen._brandBlue,
        body: SafeArea(
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.content_cut_rounded,
                  color: Colors.white,
                  size: 36,
                  semanticLabel: 'Salon scissors',
                ),
                const SizedBox(width: 10),
                Text(
                  'SalonMate',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 26,
                    letterSpacing: -0.5,
                    height: 1.1,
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
