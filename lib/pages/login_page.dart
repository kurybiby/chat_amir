import 'package:chat_amir_26/components/my_button.dart';
import 'package:chat_amir_26/components/my_textfield.dart';
import 'package:chat_amir_26/servisec/auth/auth_service.dart';

import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwController = TextEditingController();

  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  void login(BuildContext context) async {
    final authService = AuthService();
    try {
      await authService.signInWithEmailPassword(
        _emailController.text,
        _pwController.text,
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.message, size: 60, color: Color(0xFF2A2E8D)),
            const Text(
              "Welcome to our INAI team's Chat",
              style: TextStyle(color: Color(0xFF0D17C6), fontSize: 20),
            ),
            const SizedBox(height: 25),
            MyTextField(
              hintText: "Email",
              obscuretext: false,
              controller: _emailController,
            ),
            const SizedBox(height: 25),
            MyTextField(
              hintText: "Password",
              obscuretext: true,
              controller: _pwController,
            ),
            const SizedBox(height: 25),
            MyButton(
              text: "LogIn",
              onTap: () => login(context),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member?",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 38),
                GestureDetector(
                  onTap: onTap,
                  child: const Text(
                    "Register now",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}