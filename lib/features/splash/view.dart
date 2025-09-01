import 'package:activity_tracker/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:activity_tracker/routes/approutes_name.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SizedBox(height: 50),
           Image.asset(
              "images/welcome.png",
              width: 291,
              height: 294,
            ),
            SizedBox(height: 60),
            Text("Dailoz",style: TextStyle(color: Color.fromRGBO(91, 103, 202, 1),fontSize: 32,fontWeight: FontWeight.bold),),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: Text("Plan what you will do to be more organized for today, tomorrow and beyond",style: TextStyle(color: Color.fromRGBO(44, 64, 110, 1),fontSize: 14,fontWeight: FontWeight.w400),)),
            SizedBox(height: 40),
            ButtonWidget(
              buttonTitle: "Login",
              onPressed: () {
                Navigator.pushNamed(context, ApproutesName.login);
              },
            ),
            TextButton(
              onPressed: () {
                
              },
              child: Container(
                alignment: Alignment.center,
                width: 304,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Sign Up",
                  style: TextStyle(
                    color: Color.fromRGBO(91, 103, 202, 1),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
