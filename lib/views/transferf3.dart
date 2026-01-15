import 'package:ewalletapp/views/successful_view.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Transferf3 extends StatelessWidget {
  const Transferf3({super.key});

  void showLoaderAndNavigate(BuildContext context) async {
    // 1️⃣ Show loader dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Container(
          color: Colors.black.withOpacity(0.3), // background opacity
          child:  Center(
            child: Lottie.asset("assets/lottie/search_load.json")
          ),
        );
      },
    );

    // 2️⃣ Wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    // 3️⃣ Close loader
    Navigator.of(context).pop();

    // 4️⃣ Navigate to SuccessfulView
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SuccessfulView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: () {
          showLoaderAndNavigate(context);
        },
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/transfer to friend 4.png"),
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
    );
  }
}
