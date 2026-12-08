import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:planly/Feature/intro/up_loading.dart';
import 'package:planly/core/utils/text_style.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  initState() {
    super.initState;
    Future.delayed(
Duration(seconds: 3),
() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => UpLoading(),)),
      
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            'https://img.magnific.com/premium-vector/smart-plan-logo-design-templates_24599-605.jpg?semt=ais_hybrid&w=740&q=80',
          ),

          Gap(211),
          Text('It is Time Of Organized', style: getTileStyle()),
        ],
      ),
    );
  }
}
