import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobileflutter_1/controllers/calculator_controller.dart';
import 'package:mobileflutter_1/widgets/custom_button.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final CalculatorController calculatorController = Get.put(
    CalculatorController(),
  );

  @override
  Widget build(BuildContext context) {
    final Color mainCol = Color.fromARGB(244, 23, 44, 63);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            const Text(
              "ddimadiii",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("Kelas: X PPLG 1", style: TextStyle(fontSize: 18)),
            const Text("Absen: 18", style: TextStyle(fontSize: 18)),
            const Text("Jurusan : PPLG", style: TextStyle(fontSize: 18)),
            // CustomButton(
            //   label: "Logout",
            //   conHeight: 50,
            //   conWidth: 150,
            //   backColor: mainCol,
            //   onPressed: calculatorController.logout(),
            // ),
            Container(
              margin: EdgeInsets.only(top: 55),
              child: CustomButton(
                label: "Logout",
                conHeight: 50,
                conWidth: 100,
                backColor: Color.fromARGB(255, 177, 65, 54),
                onPressed: () {
                  calculatorController.logout();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
