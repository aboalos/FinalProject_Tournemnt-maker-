import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final usernameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  String? emailError;
  String? passwordError;

  void validateEmail(String value) {
    if (value.isEmpty) {
      emailError = 'Email is required';
    } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      emailError = 'Enter a valid email';
    } else {
      emailError = null;
    }
    setState(() {});
  }

  void validatePassword(String value) {
    if (value.isEmpty) {
      passwordError = 'Password is required';
    } else if (value.length < 4) {
      passwordError = 'Password must be at least 4 characters';
    } else if (!RegExp(r'[A-Za-z]').hasMatch(value) ||
        !RegExp(r'[0-9]').hasMatch(value)) {
      passwordError = 'Must contain letters and numbers';
    } else {
      passwordError = null;
    }
    setState(() {});
  }

  Future<void> registerUser() async {
    final url = Uri.parse('http://10.0.2.2:3000/auth/signup');
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": usernameController.text,
        "email": emailController.text,
        "password": passwordController.text,
      }),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("✅ Registered successfully")));
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      final data = jsonDecode(response.body);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ ${data['msg'] ?? 'Registration failed'}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup"), backgroundColor: Colors.deepPurple),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/Avatar.png'),
              ),
              SizedBox(height: 10),
              Text(
                "ClashHub",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),

              // 🌟 Form
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // 👤 Username
                    TextField(
                      controller: usernameController,
                      decoration: InputDecoration(
                        hintText: "👤 Enter your username",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 📱 Mobile
                    TextField(
                      controller: mobileController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "📱 Enter your mobile number",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 📧 Email
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: validateEmail,
                      decoration: InputDecoration(
                        hintText: "📧 Enter your email",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(),
                        errorText: emailError,
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: emailError == null
                                ? Colors.green
                                : Colors.red,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 🔒 Password
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      onChanged: validatePassword,
                      decoration: InputDecoration(
                        hintText: "🔒 Enter your password",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(),
                        errorText: passwordError,
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: passwordError == null
                                ? Colors.green
                                : Colors.red,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 🔁 Go to login
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacementNamed(context, '/login');
                        },
                        child: Text(
                          "Already registered? Go to login page.",
                          style: TextStyle(
                            color: Colors.deepPurple,
                            decoration: TextDecoration.underline,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // 🔘 Register
                    ElevatedButton(
                      onPressed: () {
                        validateEmail(emailController.text);
                        validatePassword(passwordController.text);

                        if (emailError == null && passwordError == null) {
                          registerUser();
                        }
                      },
                      child: Text("Register"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                        textStyle: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
