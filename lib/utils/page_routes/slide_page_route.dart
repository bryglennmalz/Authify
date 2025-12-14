import 'package:flutter/material.dart';

class SlidePageRoute extends PageRouteBuilder {
  final Widget child;

  SlidePageRoute(this.child) : super(
    transitionDuration: Duration(milliseconds: 500),
      transitionsBuilder:
      (
        BuildContext context,
        // The type of 'animation' is inferred from PageRouteBuilder, 
        // and sometimes needs an explicit cast.
        Animation<double> animation, 
        Animation<double> secondAnimation,
        Widget child,
      ) {
        final curvedAnimation = animation as Animation<double>;
        
        final tweenAnimation = 
            Tween<Offset>(begin: Offset(-1,0), end: Offset(0,0))
                .animate(curvedAnimation);
                
        return SlideTransition(
          position: tweenAnimation, 
          child: child
        );
      },
      pageBuilder: (BuildContext context, animation, secondAnimation) {
        return child;
      },
  ); 
}