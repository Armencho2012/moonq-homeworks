import 'package:flutter/widgets.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/logo.png', width: 180),
        const SizedBox(height: 10),
        Text(
          'ATLAS',
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontWeight: FontWeight.w900,
            fontSize: 50,
            letterSpacing: 15,
          ),
        ),
        Text(
          'The World, Discovered',
          style: TextStyle(
            color: const Color.fromARGB(200, 255, 255, 255),
            fontWeight: FontWeight.w400,
            fontSize: 15,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}