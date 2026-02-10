import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class SignupView extends StatefulWidget {
  const SignupView({Key? key}) : super(key: key);

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool hide = true; // للتحكم في إظهار/إخفاء كلمة المرور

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
            children: [
              const SizedBox(height: 80),
              const Text(
                "اهلا وسهلا فيكم",
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 70),

              // الاسم
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "الاسم الكريم",
                  filled: true,
                  fillColor: Colors.white,
                  border: outlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // الايميل
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: "ادخل الايميل",
                  filled: true,
                  fillColor: Colors.white,
                  border: outlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // كلمة المرور
              TextField(
                controller: passwordController,
                obscureText: hide,
                decoration: InputDecoration(
                  hintText: "ادخل كلمة المرور",
                  filled: true,
                  fillColor: Colors.white,
                  border: outlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(hide ? Icons.visibility_off : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        hide = !hide;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // تأكيد كلمة المرور
              TextField(
                controller: confirmPasswordController,
                obscureText: hide,
                decoration: InputDecoration(
                  hintText: "تأكيد كلمة المرور",
                  filled: true,
                  fillColor: Colors.white,
                  border: outlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              // زر التسجيل
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // إضافة وظيفة التسجيل هنا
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