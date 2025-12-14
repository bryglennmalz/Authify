import 'package:autify_app/pages/login_page.dart';
import 'package:autify_app/utils/page_routes/slide_page_route.dart';
import 'package:flutter/material.dart';
import '../utils/page_routes/fade_page_route.dart';
import '../utils/animations/login_page_animation.dart';

class AnimatedHomePage extends StatefulWidget {
  const AnimatedHomePage({super.key});

  @override
  State<AnimatedHomePage> createState() => _AnimatedHomePageState();
}

class _AnimatedHomePageState extends State<AnimatedHomePage>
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
    return HomePage(controller);
  }
}

class HomePage extends StatelessWidget {
  late double deviceHeight;
  late double deviceWidth;
  final Color primaryColor = Color.fromRGBO(125, 191, 211, 1.0);
  final Color secondaryColor = Color.fromRGBO(169, 224, 241, 1.0);
  late AnimationController controller;
  late EnterAnimation enterAnimation;

  HomePage(this.controller) {
    enterAnimation = EnterAnimation(controller);
    controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    deviceHeight = MediaQuery.of(context).size.height;
    deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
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
              SizedBox(height: deviceHeight * 0.03),
              _nameWidget(),
              SizedBox(height: deviceHeight * 0.20),
              _logoutButton(context),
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
      builder: (BuildContext context, Widget? widget) {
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

  Widget _nameWidget() {
    return Container(
      child: Text(
        "John Doe",
        style: TextStyle(
          color: primaryColor,
          fontSize: 35,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return MaterialButton(
      minWidth: deviceWidth * 0.30,
      height: deviceHeight * 0.05,
      color: Colors.white,
      child: Text(
        "Logout",
        style: TextStyle(
          fontSize: 16,
          color: primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(25.0),
        side: BorderSide(color: primaryColor, width: 3),
      ),
      onPressed: () async {
        await controller.reverse();
        Navigator.pushReplacement(context, SlidePageRoute(AnimatedLoginPage()));
      },
    );
  }
}
