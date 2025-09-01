import 'package:activity_tracker/features/login/view_model/login_view_model.dart';
import 'package:activity_tracker/validator/reg_exp.dart';
import 'package:activity_tracker/constants/appcolor.dart';
import 'package:activity_tracker/widgets/button_widget.dart';
import 'package:activity_tracker/widgets/text_button.dart';
import 'package:activity_tracker/widgets/textfield.dart';
import 'package:flutter/material.dart';
import 'package:activity_tracker/routes/approutes_name.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          // autovalidateMode: AutovalidateMode.onUserInteraction,
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Login',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 36,
                    color: Appcolors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              AppTextfield(
                hintText: 'Email',
                prefixIcon: Image.asset("images/Message.png"),
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  } else if (validateEmail(value) == false) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              AppTextfield(
                hintText: 'Password',
                controller: passwordController,
                prefixIcon: Image.asset("images/Lock.png"),
                suffixIcon: Icon(Icons.visibility),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  } else if (validatePassword(value) == false) {
                    return 'Please enter a valid password';
                  }
                  return null;
                },
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButtonWidget(
                  buttonTitle: "Forgot Password ?",
                  onPressed: () {},
                ),
              ),
              ButtonWidget(
                buttonTitle: "Login",
                onPressed: () {
                  loginAction();
                  // Navigator.pushNamed(context, ApproutesName.dashboard);
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(flex: 1, child: Divider(thickness: 1, height: 2)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text("or With"),
                  ),
                  Expanded(flex: 1, child: Divider(height: 2, thickness: 1)),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don’t have an account?"),
                    TextButtonWidget(buttonTitle: "Sign Up", onPressed: () {
                        Navigator.pushNamed(context, ApproutesName.signup);
                      }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void loginAction() async {
    if (_formKey.currentState!.validate()) {
      final loginVM = Provider.of<LoginViewModel>(context, listen: false);
      final loginData = await loginVM.login(
        emailController.text,
        passwordController.text,
      );
      if (loginData.success) {
        // Navigate to another screen or show success message
        Fluttertoast.showToast(
          msg: loginData.message,
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      } else {
        Fluttertoast.showToast(
          msg: loginData.message,
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
      print("Form is valid");
    } else {
      print("Form is invalid");
    }
  }
}

