

import 'package:flutter/material.dart';
class scaleTranition extends PageRouteBuilder{
  final page;
  scaleTranition({this.page}):super(
    pageBuilder: (context,animation,animationtwo)=>page,
    transitionsBuilder: (context,animation,animationtwo,child){
      var begin=0.0;
      var end=1.0;
      var tween=Tween(begin: begin,end: end);
      var curvesanimation=CurvedAnimation(parent: animation, curve: Curves.easeInOutSine);
      return ScaleTransition(scale:tween.animate(curvesanimation),child:child);
    }
  );

}