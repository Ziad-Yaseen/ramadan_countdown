import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/app_animation.dart';
import '../widgets/splash_scene.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _markSize = 240.0;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      context.go(RouteNames.countdown);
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
      backgroundColor: AppColorsDark().kBackground,
      body: Stack(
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
            left: 0,
            right: 0,
            child: Column(
              children: [
                Image.asset(
                  'assets/splash/splash_mark.png',
                  width: _markSize,
                  height: _markSize,
                ),
                const Gap(13),
                FadeTransition(
                  opacity: AppAnimation.textFade(_c),
                  child: Column(
                    children: [
                      Text(
                        'عدّاد رمضان',
                        style: GoogleFonts.reemKufi(
                          fontSize: 44,
                          height: 1.3,
                          color: AppColorsDark().kAccent,
                        ),
                      ),
                      const Gap(13.18),
                      Text(
                        'من رمضان إلى رمضان',
                        style: GoogleFonts.amiri(
                          fontSize: 20,
                          height: 1.5,
                          color: AppColorsDark().kTextMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
