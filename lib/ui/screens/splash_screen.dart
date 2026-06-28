import 'dart:async';

 import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_task_manager/ui/controllers/auth_controller.dart';
import 'package:my_task_manager/ui/screens/login_screen.dart';
import 'package:my_task_manager/ui/screens/main_nav_bar_holder.dart';
import 'package:my_task_manager/ui/widgets/screen_background.dart';

import '../utils/asset_path.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _moveToNextScreen();
  }

  void _moveToNextScreen() {
    _navigationTimer = Timer(const Duration(seconds: 3), () async {
      if (!mounted) {
        return;
      }
      final bool isLoggedIn = await AuthController.isUserAlreadyLoggedIn();
      if(isLoggedIn) {
        await AuthController.getUserData();
        Navigator.pushReplacementNamed(context, MainNavBarHolder.name);
      }else {
        Navigator.pushReplacementNamed(context, LoginScreen.name);
      }
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Center(
          child: SvgPicture.asset(
            AssetPaths.logoSvg,
            height: 40,
          ),
        ),
      ),
    );
  }
}
