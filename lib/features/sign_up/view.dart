import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 6),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Color.fromRGBO(91, 103, 202, 1),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                TextFormField(
                  controller: usernameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    } else if (value.length < 2 || value.length > 30) {
                      return 'User name must be between 2 and 30 characters';
                    }
                    return null;
                  },
                  style: TextStyle(color: Colors.grey.withOpacity(0.3)),
                  decoration: InputDecoration(
                    labelText: "Username",
                    labelStyle: TextStyle(color: Colors.black.withOpacity(0.3),
                      fontSize: 16,
                    ),
                    prefixIcon: Image.asset("images/Message.png"),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    } else if (validateEmail(value)) {
                      return null;
                    } else {
                      return "Please enter a valid email";
                    }
                  },
                  decoration: InputDecoration(
                    labelText: "Email ID",
                    labelStyle: TextStyle(color: Colors.black.withOpacity(0.3),fontSize: 16),
                    prefixIcon: Image.asset("images/Lock.png"),
                  ),
                ),
                SizedBox(height: 20),
                TextFormField(
                  // prefixIcon: Image.asset("images/Message.png"),
                  controller: passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    } else if (validatePassword(value)) {
                      return null;
                    } else {
                      return "Please enter a valid password";
                    }
                  },
                  decoration: InputDecoration(
                    labelText: "Password",
                    labelStyle: TextStyle(color: Colors.black.withOpacity(0.3),
                      fontSize: 16,
                    ),
                    prefixIcon: Image.asset("images/Lock.png"),
                  ),
                ),
                SizedBox(height: 50),
                TextButton(
                  onPressed: () {
                    validateSignup();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 304,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(91, 103, 202, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Create",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text("or With",),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.withOpacity(0.4)),
                      ),
                      child: Image.asset("images/google.png"),
                    ),
                    SizedBox(width: 20),
                    Container(
                      width: 40,
                      height: 40,
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.withOpacity(0.4)),
                      ),
                      child: Image.asset(
                        "images/facebook.png",
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 150),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Have any account?",
                      style: TextStyle(
                        color: Color.fromRGBO(44, 64, 110, 1),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, "/signup");
                      },
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Color.fromRGBO(44, 64, 110, 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool validateEmail(String email) {
    final bool emailValid = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email);
    return emailValid;
  }

  bool validatePassword(String password) {
    final bool passwordValid = RegExp(
      r"^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$",
    ).hasMatch(password);
    return passwordValid;
  }

  void validateSignup() {
    if (_formKey.currentState!.validate()) {
      print("Sign Up done");
    } else {
      print("Invalid Data ");
    }
  }
}
