import 'package:flutter/material.dart';
import 'package:glaubetech_test/ui/screens/home_screen.dart';
import 'package:glaubetech_test/ui/widgets/myButton.dart';
import 'package:glaubetech_test/ui/widgets/myTextfield.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 30, 16, 0),
              child: Text(
                "Welcome Back 👋",
                style: GoogleFonts.poppins(
                    fontSize: 23, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 8),
              child: Text(
                "Please enter email and password for login",
                style: GoogleFonts.inter(
                    fontSize: 15, fontWeight: FontWeight.w300),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 30, 16, 8),
              child: Text("Your Email",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 8),
              child: MyTextfieldWidget(
                controller: _usernameController,
                hint: "Enter your Email",
                onpressed: () {},
                validator: (val) {
                  return val == null || val.isEmpty ? "Enter Email" : null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 30, 16, 8),
              child: Text("Password",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 8),
              child: MyTextfieldWidget(
                controller: _passwordController,
                hint: "Enter your Password",
                onpressed: () {},
                validator: (val) {
                  return val == null || val.isEmpty ? "Enter Password" : null;
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 50, 16, 8),
              child: Mybutton(title: "Login", onTap: _login),
            ),
          ],
        ),
      ),
    );
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    if (_usernameController.text == "admin@gmail.com" &&
        _passwordController.text == "12345678") {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          "Login success",
          style: GoogleFonts.inter(fontSize: 16, color: Colors.white),
        ),
        backgroundColor: Colors.green,
        padding: EdgeInsets.all(5),
      ));
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (context) => HomeScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          "Please enter Correct user name and Password",
          style: GoogleFonts.inter(fontSize: 16, color: Colors.white),
        ),
        backgroundColor: Colors.red,
        padding: EdgeInsets.all(5),
      ));
    }
  }
}
