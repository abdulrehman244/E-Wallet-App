import 'package:ewalletapp/views/transferToFriend_view.dart';
import 'package:flutter/material.dart';

class TransferView extends StatelessWidget {
  const TransferView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TransfertofriendView()),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/transfer.png"),
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:ewalletapp/utils/appcolor.dart';
// import 'package:ewalletapp/views/transferToFriend_view.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';

// class TransferView extends StatelessWidget {
//   const TransferView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Container(
//               child: SvgPicture.asset(
//                 "assets/images/transfer.svg",
//                 fit: BoxFit.fill,
//               ),
//             ),
//           ),
//           Positioned(
//             left: 0,
//             right: 0,
//             top: 5,
//             child: Container(height: 39, color: Appcolor.appcolor),
//           ),

//           Positioned(
//             left: 20,
//             right: 201,
//             top: 170,
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => TransfertofriendView(),
//                   ),
//                 );
//               },
//               child: Container(height: 100, width: 20, color: Colors.red),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
