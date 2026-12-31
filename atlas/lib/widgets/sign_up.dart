import 'package:atlas/widgets/auth_logo.dart';
import 'package:atlas/widgets/auth_switch_bar.dart';
import 'package:flutter/widgets.dart';
import 'package:glass/glass.dart';

class SignUp extends StatelessWidget {
  const SignUp({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final AuthOption selected;
  final ValueChanged<AuthOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/landscape2.png'),
              fit: BoxFit.cover,
              opacity: 0.7,
              colorFilter: ColorFilter.mode(
                Color.fromARGB(50, 0, 0, 0),
                BlendMode.darken,
              ),
            )
          ),
        ),
        Column(
          children: [
            SizedBox(height: 110,),
            Align(
              alignment: Alignment.topCenter,
              child: AuthLogo()
            ),
            Expanded(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 20),
                          Align(
                            alignment: Alignment.topCenter,
                            child: Column(
                              children: [
                                Text(
                                  'Բարի վերադարձ',
                                  style: TextStyle(
                                    color: const Color.fromARGB(200, 255, 255, 255),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 24,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 50),
                                  child: Text(
                                    'Քո հաջորդ ճամփորդությունը սկսվում է այստեղից:',
                                    style: TextStyle(
                                      color: const Color.fromARGB(200, 255, 255, 255),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(height: 12),
                                AuthSwitchBar(
                                  selected: selected,
                                  onChanged: onChanged,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).asGlass(
                      clipBorderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
            ),
          ],
        )
      ]);
  }
}
