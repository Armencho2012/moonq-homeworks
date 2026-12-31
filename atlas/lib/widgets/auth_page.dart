import 'package:atlas/widgets/auth_logo.dart';
import 'package:atlas/widgets/auth_switch_bar.dart';
import 'package:atlas/widgets/email_field.dart';
import 'package:atlas/widgets/password_field.dart';
import 'package:flutter/widgets.dart';
import 'package:glass/glass.dart';
import 'package:material_ui/material_ui.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key, required this.selected, required this.onChanged});

  final AuthOption selected;
  final ValueChanged<AuthOption> onChanged;

  bool get _isSignUp => selected == AuthOption.signUp;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                _isSignUp ? 'assets/landscape2.png' : 'assets/landscape1.png',
              ),
              fit: BoxFit.cover,
              opacity: 0.7,
              colorFilter: ColorFilter.mode(
                _isSignUp
                    ? const Color.fromARGB(70, 0, 90, 120)
                    : const Color.fromARGB(50, 0, 0, 0),
                _isSignUp ? BlendMode.color : BlendMode.darken,
              ),
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: _isSignUp
                  ? const [
                      Color(0x88052D3A),
                      Color(0x44257482),
                      Color(0xCC061B2A),
                    ]
                  : const [
                      Color(0x99071622),
                      Color(0x33102838),
                      Color(0xDD061521),
                    ],
            ),
          ),
        ),
        Column(
          children: [
            const SizedBox(height: 88),
            const Align(alignment: Alignment.topCenter, child: AuthLogo()),
            Expanded(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(18, 24, 18, 24),
                      decoration: BoxDecoration(
                        color: const Color(0xB80B2433),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: const Color(0x55FFFFFF),
                          width: 1,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x44000000),
                            blurRadius: 28,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _isSignUp ? 'Միացիր մեզ' : 'Բարի վերադարձ',
                            style: const TextStyle(
                              color: Color.fromARGB(200, 255, 255, 255),
                              fontWeight: FontWeight.w800,
                              fontSize: 26,
                              letterSpacing: 0.2,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 8,
                            ),
                            child: Text(
                              _isSignUp
                                  ? 'Ստեղծիր հաշիվ և սկսիր բացահայտել աշխարհը:'
                                  : 'Քո հաջորդ ճամփորդությունը սկսվում է այստեղից:',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color.fromARGB(200, 255, 255, 255),
                                fontWeight: FontWeight.w400,
                                fontSize: 15,
                                height: 1.4,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          AuthSwitchBar(
                            selected: selected,
                            onChanged: onChanged,
                          ),
                          const SizedBox(height: 22),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              children: [
                                EmailField(),
                                SizedBox(height: 14),
                                PasswordField(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).asGlass(clipBorderRadius: BorderRadius.circular(30)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
