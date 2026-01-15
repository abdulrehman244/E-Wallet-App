import 'package:ewalletapp/utils/appcolor.dart';
import 'package:ewalletapp/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Container(color: Appcolor.appcolor),
          Positioned(
            top: 200,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(color: Colors.white, height: 400),
          ),
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.white,
              ),
              height: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Text(
                            "G",
                            style: TextStyle(
                              color: Appcolor.appcolor,
                              fontWeight: FontWeight.bold,
                              fontSize: 60,
                              fontFamily: "Rubix",
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "CashEase",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 60,
                              fontFamily: "Rubix",
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 50),

                      Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 25),
                      Text("Email"),

                      TextField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          filled: true,
                          fillColor: Color(0xFFF0F2F5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("Password"),
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          filled: true,
                          fillColor: Color(0xFFF0F2F5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "SignUp",
                            style: TextStyle(
                              color: Appcolor.appcolor,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 50),
                      SizedBox(height: 10),
                    Padding(
  padding: const EdgeInsets.symmetric(horizontal: 45),
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Appcolor.appcolor,
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
    ),
    onPressed: () async {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return Container(
            color: Colors.black.withOpacity(0.3),
            child: Center(
              child: Lottie.asset("assets/lottie/search_load.json")
            ),
          );
        },
      );

      await Future.delayed(const Duration(seconds: 3));
      Navigator.of(context).pop();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeView(),
        ),
      );
    },



    child: const Text(
      "Login",
      style: TextStyle(fontSize: 20),
    ),
  ),
),

                    
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

