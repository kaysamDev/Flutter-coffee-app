import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/sign_in_page.dart';

class SingUpPage extends StatelessWidget {
  const SingUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: 280,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -140,
                  left: 0,
                  right: 0,
                  child: Image.asset(
                    "assets/images/coffee_image.png",
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 29,
          ),
          Text(
            "Sign Up",
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          Text("We've already met!"),
          SizedBox(
            height: 83,
          ),
          SizedBox(
            width: 350,
            height: 75,
            child: TextField(
              controller: TextEditingController(),
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "PHONE NUMBER",
                prefixIcon: Icon(Icons.phone_android),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Color(0xffA97C37)),
                ),
                filled: true,
                fillColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.focused)) {
                    return Color.fromARGB(255, 243, 243, 243);
                  }
                  return Color(0xFFF9F9F9);
                }),
              ),
            ),
          ),
          SizedBox(
            width: 350,
            height: 75,
            child: TextField(
              controller: TextEditingController(),
              keyboardType: TextInputType.visiblePassword,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "PASSWORD",
                prefixIcon: Icon(Icons.password),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Color(0xffA97C37)),
                ),
                filled: true,
                fillColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.focused)) {
                    return Color.fromARGB(255, 243, 243, 243);
                  }
                  return Color(0xFFF9F9F9);
                }),
              ),
            ),
          ),
          SizedBox(
            width: 350,
            height: 75,
            child: TextField(
              controller: TextEditingController(),
              keyboardType: TextInputType.visiblePassword,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "RE-PASSWORD",
                prefixIcon: Icon(Icons.password),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Color(0xffA97C37)),
                ),
                filled: true,
                fillColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.focused)) {
                    return Color.fromARGB(255, 243, 243, 243);
                  }
                  return Color(0xFFF9F9F9);
                }),
              ),
            ),
          ),
          InkWell(
            child: Text(
              "Forgot password?",
              style: TextStyle(
                color: Color(0xffA97C37),
                decoration: TextDecoration.underline,
              ),
            ),
            onTap: () => "",
          ),
          const SizedBox(height: 50),
          Container(
            height: 56,
            width: 350,
            decoration: BoxDecoration(
              color: Color(0xff55433C),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(),
                  SizedBox(),
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(),
                  CircleAvatar(
                    backgroundColor: Color(0xffA97C37),
                    foregroundColor: Colors.white,
                    child: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 22),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              children: [
                const TextSpan(text: "Already have an account? "),
                TextSpan(
                  text: "Sign In",
                  style: const TextStyle(
                    color: Color(0xffA97C37),
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => (
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInPage()),
                      ),
                    ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
