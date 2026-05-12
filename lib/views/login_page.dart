import 'package:flutter/material.dart';
import '../controllers/auth_services.dart';
import 'home.dart';
import 'sign_up_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Biến lưu thông báo lỗi
  String? emailError;
  String? passwordError;

  void validateAndLogin() async {
    setState(() {
      // Kiểm tra email trống
      emailError = emailController.text.isEmpty ? "Email cannot be empty." : null;
      // Kiểm tra mật khẩu ít hơn 8 ký tự
      passwordError = passwordController.text.length < 8 
          ? "Password should have atleast 8 characters." 
          : null;
    });

    // Nếu không có lỗi thì mới gọi logic Login
    if (emailError == null && passwordError == null) {
      await AuthServices().login(emailController.text, passwordController.text);
      if (mounted) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF7F5), // Màu nền hơi hồng cực nhẹ theo ảnh
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Login",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              // Ô nhập Email
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  errorText: emailError, // Hiển thị lỗi ở đây
                  labelStyle: const TextStyle(color: Colors.redAccent),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 0.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 1),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Ô nhập Password
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  errorText: passwordError, // Hiển thị lỗi ở đây
                  labelStyle: const TextStyle(color: Colors.redAccent),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 0.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 1),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 1),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Nút Login
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: validateAndLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFDEEE9),
                    foregroundColor: const Color(0xFF8D6E63),
                    shape: const StadiumBorder(), // Bo tròn 2 đầu như ảnh
                    elevation: 0,
                  ),
                  child: const Text("Login", style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 15),

              // Nút Google
              // Nút Google
SizedBox(
  width: double.infinity,
  height: 55,
  child: OutlinedButton(
    onPressed: () {},
    style: OutlinedButton.styleFrom(
      shape: const StadiumBorder(),
      side: const BorderSide(color: Colors.grey, width: 0.5),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Thêm errorBuilder để chống tràn màn hình khi mất mạng
        Image.network(
          'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_Color_Logo.svg/1200px-Google_Color_Logo.svg.png',
          height: 24,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.g_mobiledata, color: Colors.red, size: 30),
        ),
        const SizedBox(width: 10),
        // Dùng Flexible để chữ không bao giờ bị tràn
        const Flexible(
          child: Text(
            "Continue with Google",
            style: TextStyle(color: Color(0xFF8D6E63), fontSize: 16),
            overflow: TextOverflow.ellipsis, // Nếu chật quá thì hiện dấu ...
          ),
        ),
      ],
    ),
  ),
),

              // Dòng chữ cuối
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have and account? ", style: TextStyle(color: Colors.black54)),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) =>  SignUpPage())),
                    child: const Text("Sign Up", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFE57373))),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}