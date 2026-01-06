import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:run_way/screans/home/home.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        (MaterialPageRoute(builder: (context) => Home())),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Center(child: SvgPicture.asset("images/svg/Grabber.svg"))],
      ),
    );
  }
}
