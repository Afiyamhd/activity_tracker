import 'package:flutter/material.dart';

class UserInfoCard extends StatelessWidget {
  const UserInfoCard({Key? key, required this.userName, required this.infoText})
    : super(key: key);
  final String userName;
  final String infoText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                userName,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              Text(
                infoText,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          SizedBox(
            width: 20, // You can adjust width
            height: 20, // and height as needed
            child: Image.asset(
              "images/Person=Ed, Skin Tone=White, Posture=1 Happy.png",
            ),
          ),
        ],
      ),
    );
  }
}
