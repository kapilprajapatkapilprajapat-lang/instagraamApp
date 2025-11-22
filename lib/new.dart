import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FirstScreen());
  }
}

class FirstScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController PasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        childrimport 'package:kpnewapp/secondscreen.dart';
n: [
          Image.asset("assets/Images/Instagram.png", color: Colors.black),
          SizedBox(height: 20),
          SizedBox(
            width: 300,
            child: TextField(
              controller: emailController,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                hintText: "phone number,email or username",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),
          SizedBox(
            width: 300,
            child: TextField(
              controller: PasswordController,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                hintText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(height: 30),
          SizedBox(
            height: 45,
            width: 300,
            child: ElevatedButton(
              onPressed: () {
                print(emailController.text.toString());
                print(PasswordController.text.toString());
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Secondscreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text("Login", style: TextStyle(color: Colors.white)),
            ),
          ),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ForgotPassword()),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Forgot your login details?,",
                  style: TextStyle(fontSize: 12, color: Colors.black),
                ),
                Text(
                  "Get help logging in.",
                  style: TextStyle(fontSize: 16, color: Colors.purple),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            "-------------------------OR-------------------------",
            style: TextStyle(fontSize: 20),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 50,
                child: Image.asset("assets/Images/Shape.png"),
              ),
              Text(
                "Log in With Facebook",
                style: TextStyle(fontSize: 16, color: Colors.blue),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: 45,
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blue),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(child: Text("Create New Account")),
        ),
      ),
    );
  }
}

class Secondscreen extends StatelessWidget {
  const Secondscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Second Screen")));
  }
}

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Forgot")));
  }

