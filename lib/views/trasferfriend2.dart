import 'package:ewalletapp/views/transferf3.dart';
import 'package:flutter/material.dart';

class Trasferfriend2 extends StatelessWidget {
  const Trasferfriend2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.red,
      // ),
      body: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => Transferf3()));
        },
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/images/transfer to friend 2.png"),fit: BoxFit.fill)
          ),
        ),
      ),
    );
  }
}