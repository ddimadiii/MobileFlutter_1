import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobileflutter_1/widgets/custom_button.dart';
import 'package:mobileflutter_1/widgets/custom_textfield.dart';
import 'package:mobileflutter_1/controllers/login_controller.dart'; // sesuaikan path

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final LoginController controller = Get.find<LoginController>();

  @override
  Widget build(BuildContext context) {
    final Color mainCol = Color.fromARGB(244, 23, 44, 63);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Login",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Image.asset("lib/assets/loginn.png", height: 200),
            SizedBox(height: 50),
            CustomTextfield(
              label: "Username",
              obscureText: false,
              txtController: controller.usernameController,
            ),
            const SizedBox(height: 16),
            CustomTextfield(
              label: "Password",
              obscureText: true,
              txtController: controller.passwordController,
            ),
            const SizedBox(height: 32),
            CustomButton(
              onPressed: () {
                controller.login();
              },
              label: 'Login',
              conHeight: 50,
              conWidth: 300,
              backColor: mainCol,
            ),
          ],
        ),
      ),
    );
  }
}
