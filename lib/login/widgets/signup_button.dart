import '../../ZL_register/screens/signup_page.dart';
import 'package:flutter/material.dart';

import '../../login/constants/loginStyleConstants.dart';

class SignUpButton extends StatelessWidget {
  final double? sizeOfButton;
  const SignUpButton({
    Key? key,
    required this.sizeOfButton,
    required this.buttonText,
  }) : super(key: key);

  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * sizeOfButton!,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(5),
      ),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            side: const BorderSide(
              color: Color(0xFF0099CC),
            )),
        onPressed: (() {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SignUpPage(),
              // NewSignUpPage(),
            ),
          );
        }),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(
            buttonText,
            style: kBodyTextBig,
          ),
        ),
      ),
    );
  }
}
