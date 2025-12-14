import 'package:flutter/material.dart';
import '../utils/animations/login_page_animation.dart';
import '../utils/page_routes/fade_page_route.dart';
import 'home_page.dart';

class AnimatedLoginPage extends StatefulWidget {
  const AnimatedLoginPage({super.key});

  @override
  State<AnimatedLoginPage> createState() => _AnimatedLoginPageState();
}

class _AnimatedLoginPageState extends State<AnimatedLoginPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
      reverseDuration: Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoginPage(controller);
  }
}

class LoginPage extends StatelessWidget {
  final Color primaryColor = Color.fromRGBO(125, 191, 211, 1.0);
  final Color secondaryColor = Color.fromRGBO(169, 224, 241, 1.0);
  late double deviceHeight;
  late double deviceWidth;
  late AnimationController controller;
  late EnterAnimation enterAnimation;

  LoginPage(this.controller) {
    enterAnimation = EnterAnimation(controller);
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    deviceHeight = MediaQuery.of(context).size.height;
    deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: primaryColor,
      body: Align(
        alignment: AlignmentGeometry.center,
        child: Container(
          width: deviceWidth,
          height: deviceHeight * 0.60,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _avatarWidget(),
              SizedBox(height: deviceHeight * 0.05),
              _emailTextField(),
              _passwordTextField(),
              SizedBox(height: deviceHeight * 0.10),
              _loginButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarWidget() {
    double circleD = deviceHeight * 0.25;
    return AnimatedBuilder(
      animation: enterAnimation.controller,
      builder: (BuildContext _context, Widget? _widget) {
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.diagonal3Values(
            enterAnimation.circleSize.value,
            enterAnimation.circleSize.value,
            1,
          ),
          child: Container(
            height: circleD,
            width: circleD,
            decoration: BoxDecoration(
              color: secondaryColor,
              borderRadius: BorderRadius.circular(500),
              image: DecorationImage(
                image: AssetImage('assets/images/main_avatar.png'),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _emailTextField() {
    return Container(
      width: deviceWidth * 0.70,
      child: TextField(
        cursorColor: Colors.white,
        autocorrect: false,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: "John.doe@email.com",
          hintStyle: TextStyle(color: Colors.grey[300]),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _passwordTextField() {
    return Container(
      width: deviceWidth * 0.70,
      child: TextField(
        obscureText: true,
        cursorColor: Colors.white,
        autocorrect: false,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: "Password",
          hintStyle: TextStyle(color: Colors.grey[300]),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _loginButton(BuildContext context) {
    return MaterialButton(
      minWidth: deviceWidth * 0.30,
      height: deviceHeight * 0.05,
      color: Colors.white,
      child: Text(
        "Login",
        style: TextStyle(
          fontSize: 16,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(25.0),
        side: BorderSide(color: Colors.white),
      ),
      onPressed: () async {
        await controller.reverse();
        Navigator.pushReplacement(
          context, 
          FadePageRoute(AnimatedHomePage())
        );
      },
    );
  }
}
