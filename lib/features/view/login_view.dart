import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final email = TextEditingController();
  final password = TextEditingController();

  OutlineInputBorder outlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade400),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              const Text(
                "تسوق بكل يسر وسهوله",
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 70),

              // حقل الإيميل
              TextField(
                controller: email,
                decoration: InputDecoration(
                  hintText: "ادخل الايميل",
                  filled: true,
                  fillColor: Colors.white,
                  border: outlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // حقل كلمة المرور (بدون أيقونة)
              TextField(
                controller: password,
                obscureText: true, // دايم تكون الكلمة مخفية
                decoration: InputDecoration(
                  hintText: "ادخل كلمة المرور",
                  filled: true,
                  fillColor: Colors.white,
                  border: outlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => SplashView()));
                  },
                  child: const Text(
                    "اضغط",
                    style: TextStyle(fontSize: 30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
