import 'dart:async';
import 'dart:ui' as ui;

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../main.dart';
import '../widget/particle/particle_widget.dart';

class SplashPage extends StatefulWidget {
  static ui.FragmentShader? shader;

  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    _mockCheckForSession().then((status) {
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (BuildContext context, _, __) => const MyHomePage(),
          transitionsBuilder:
              (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
            return FadeTransition(
              opacity: Tween(begin: 0.0, end: 1.0).animate(animation),
              child: child,
            );
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<bool> _mockCheckForSession() async {
    await Future.delayed(const Duration(milliseconds: 2400), () {});
    return true;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return Scaffold(
      backgroundColor: Colors.black38,
      body: Stack(
        alignment: Alignment.center,
        children: [
          const Positioned.fill(child: ParticlesWidget(30)),
          Center(
            child: Stack(alignment: Alignment.center, children: [
              Positioned(
                  child: SizedBox(
                width: 80,
                height: 80,
                child: Image.asset(
                  'assets/image/ic_launcher.png',
                ),
              )),
            ]),
          ).animate().slideY(duration: 800.ms, curve: Curves.easeInQuad, begin: 0, end: -0.25).fadeIn(),
          Positioned(
              top: 260,
              child: DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 30.0,
                  fontFamily: 'Agne',
                ),
                child: AnimatedTextKit(
                  animatedTexts: [
                    TypewriterAnimatedText('Halo Wallpaper'),
                  ],
                ),
              )),
          const Positioned(
            bottom: 60,
            child: Text(
              "High quality wallpaper",
              style: TextStyle(color: Colors.white54),
            ),
          )
        ],
      ),
    );
  }
}
