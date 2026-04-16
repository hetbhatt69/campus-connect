import 'package:flutter/material.dart';
import 'dashboard.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool obscure = true;
  int selectedRole = 0;

  void login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen(role: selectedRole)),
      );
    }
  }

  Widget roleButton(int index, String text) {
    bool isSelected = selectedRole == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedRole = index),
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "CampusConnect",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 🔥 ROLE BUTTONS
            Row(
              children: [
                roleButton(0, "Student"),
                roleButton(1, "Faculty"),
                roleButton(2, "Admin"),
              ],
            ),

            const SizedBox(height: 20),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: "Email"),
                    validator: (v) => v!.contains("@") ? null : "Invalid email",
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    obscureText: obscure,
                    decoration: InputDecoration(
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscure ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () => setState(() => obscure = !obscure),
                      ),
                    ),
                    validator: (v) => v!.length < 6 ? "Min 6 characters" : null,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(onPressed: login, child: const Text("Login")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
