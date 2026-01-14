import 'package:ewalletapp/utils/appcolor.dart';
import 'package:ewalletapp/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// class LoginView extends StatefulWidget {

//    LoginView({super.key});

//   @override
//   State<LoginView> createState() => _LoginViewState();
// }

// class _LoginViewState extends State<LoginView> {
//   bool isPasswordHidden = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: true,

//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Container(
//               child: SvgPicture.asset("assets/images/Login.svg",fit: BoxFit.fill,),
//             ),
//           ),

//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               color: Appcolor.appcolor,
//               height: 35,
//             ),
//           ),

//         Positioned(
//   left: 0,
//   right: 0,
//   bottom: 0,
//   child: AnimatedPadding(
//     duration: const Duration(milliseconds: 250),
//     curve: Curves.easeOut,
//     padding: EdgeInsets.only(
//       bottom: MediaQuery.of(context).viewInsets.bottom + 80,
//     ),
//     child: Container(
//       height: 180,
//       color: Colors.white,
//       padding: const EdgeInsets.symmetric(horizontal: 25),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [

//           /// Email
//           TextField(
//             keyboardType: TextInputType.emailAddress,
//             decoration: InputDecoration(
//               hintText: "Email",
//               prefixIcon: Icon(Icons.email),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(5),
//               ),
//             ),
//           ),

//           const SizedBox(height: 10),

//           Text(
//             "Password",
//             style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
//           ),

//           const SizedBox(height: 4),

//           /// Password
//           TextField(
//             obscureText: isPasswordHidden,
//             decoration: InputDecoration(
//               hintText: "Password",
//               prefixIcon: Icon(Icons.lock),
//               suffixIcon: IconButton(
//                 icon: Icon(
//                   isPasswordHidden
//                       ? Icons.visibility_off
//                       : Icons.visibility,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     isPasswordHidden = !isPasswordHidden;
//                   });
//                 },
//               ),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(5),
//               ),
//             ),
//           ),
//         ],
//       ),
//     ),
//   ),
// ),

//         ],
//       ),
//     );
//   }
// }

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  Future<void> loader() async {
    await Future.delayed(Duration(seconds: 3));
  }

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
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeView(),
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


// class AnimatedLoginButton extends StatefulWidget {
//   final Future<void> Function() onTap;


//   const AnimatedLoginButton({super.key, required this.onTap});

//   @override
//   State<AnimatedLoginButton> createState() => _AnimatedLoginButtonState();
// }

// class _AnimatedLoginButtonState extends State<AnimatedLoginButton>
//     with SingleTickerProviderStateMixin {
//   bool isLoading = false;
//   late AnimationController controller;
//   late Animation<double> scale;

//   @override
//   void initState() {
//     super.initState();
//     controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 200),
//     );
//     scale = Tween(begin: 1.0, end: 0.95).animate(controller);
//   }
// void onPressed() async {
//   controller.forward();
//   setState(() => isLoading = true);

//   await Future.delayed(const Duration(seconds: 3));

//   if (!mounted) return; // 🔥 MOST IMPORTANT LINE

//   controller.reverse();
//   setState(() => isLoading = false);

//   await widget.onTap();
// }

// @override
// void dispose() {
//   controller.dispose();
//   super.dispose();
// }




//   @override
//   Widget build(BuildContext context) {
//     return ScaleTransition(
//       scale: scale,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(30),
//         onTap: isLoading ? null : onPressed,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           height: 55,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             gradient:  LinearGradient(
//               colors: [
//                 Appcolor.appcolor,
//                 Color(0xff6A11CB),
//                 // Color(0xff2575FC),
//               ],
//             ),
//             borderRadius: BorderRadius.circular(30),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.blue.withOpacity(0.4),
//                 blurRadius: 15,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: Center(
//             child: isLoading
//                 ?  SizedBox(
//                     height: 70,
//                     width: 70,
//                     child: Lottie.asset(
//           "assets/lottie/loader.json",
//           width: 100,
//           height: 100,
//         ),
//                   )
//                 : const Text(
//                     "LOGIN",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 1.2,
//                     ),
//                   ),
//           ),
//         ),
//       ),
//     );
//   }
// }     

