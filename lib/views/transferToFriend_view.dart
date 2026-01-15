import 'package:ewalletapp/utils/appcolor.dart';
import 'package:ewalletapp/views/trasferfriend2.dart';
import 'package:flutter/material.dart';

class TransfertofriendView extends StatefulWidget {
  const TransfertofriendView({super.key});

  @override
  State<TransfertofriendView> createState() => _TransfertofriendViewState();
}

class _TransfertofriendViewState extends State<TransfertofriendView> {
  String enteredAmount = "";
  final TextEditingController controller = TextEditingController();

  void openAmountDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // keyboard ke liye zaroori
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // 🔑 height kam rakhne ke liye
            children: [
              const Text(
                "Enter Amount",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                autofocus: true, // keyboard turant open
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true, // height kam kare
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 12,
                  ),
                  hintText: "Enter number",
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolor.appcolor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      enteredAmount = controller.text;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/transfer to friend 1.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 335,
              left: 100,
              right: 100,
              child: GestureDetector(
                onTap: openAmountDialog,
                child: Container(
                  alignment: Alignment.center,
                  color: Colors.white,
                  height: 45,

                  child: Text(
                    enteredAmount.isEmpty ? "Rp 0" : "Rp $enteredAmount.000",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              left: 20,
              right: 20,
              bottom: 27,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Trasferfriend2()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Appcolor.appcolor,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  height: 50,
                  child: Center(
                    child: Text(
                      "Proceed To Transfer",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          
            Positioned(
              left: 170,
              right: 10,
              top: 220,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Trasferfriend2()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  height: 50,
                  width: 50,
                ),
              ),
            ),
          
          
          
          
          ],
        ),
      ),
    );
  }
}
