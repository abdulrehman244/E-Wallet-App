import 'package:ewalletapp/utils/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              child: SvgPicture.asset("assets/images/homepage.svg",fit: BoxFit.fill,),
            ),

          ),
          Positioned(
            left: 0,
            right: 0,
            top: 5,
            child: Container(
              height: 39,
              color: Appcolor.appcolor,
            ),
          )
        ],
      ),
    );
  }
}