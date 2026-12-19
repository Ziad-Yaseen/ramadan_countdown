import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/route_names.dart';
import '../../../core/utils/app_animation.dart';
import '../widgets/splash_scene.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _markSize = 240.0;

  static const _bg = Color(0xFF0E1630);
  static const _gold = Color(0xFFF2C14E);
  static const _muted = Color(0xFFA9B4D0);

  @override
  void initState() {
    super.initState();
    _start();
  }

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  Future<void> _start() async {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      // context.go(RouteNames.countdown);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        alignment: .center,
        children: [
          FadeTransition(
            opacity: AppAnimation.bgFade(_c),
            child: const Stack(
              children: [
                Positioned.fill(child: StarsBackdrop()),
                Align(alignment: Alignment.bottomCenter, child: Skyline()),
              ],
            ),
          ),
          Positioned(
            top: height / 5 + _markSize / 30,
            child: Image.asset(
              'assets/splash/splash_mark.png',
              width: _markSize,
              height: _markSize,
            ),
          ),
          Positioned(
            top: height / 2 + _markSize / 30,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: AppAnimation.textFade(_c),
              child: Column(
                children: [
                  Text(
                    'عدّاد رمضان',
                    style: GoogleFonts.reemKufi(
                      fontSize: 44,
                      height: 1.3,
                      color: _gold,
                    ),
                  ),
                  const Gap(13.18),
                  Text(
                    'من رمضان إلى رمضان',
                    style: GoogleFonts.amiri(
                      fontSize: 20,
                      height: 1.5,
                      color: _muted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
