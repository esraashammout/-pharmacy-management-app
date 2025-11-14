import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import '../constant.dart';
import '../network/remote/dio_helper.dart';
import '../shared/local/cash_helper.dart';

class Test extends StatefulWidget {
   Test({super.key});
   getToken()async{
     myToken=(await FirebaseMessaging.instance.getToken())!;
    print(myToken);
   }

  @override
  State<Test> createState() => _TestState();
}

class _TestState extends State<Test> {
  void initState(){
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      body: Center(
        child: MaterialButton(
          color: Colors.pink,
            onPressed:()async{
            await  sendMessage();

            }
        ),
      ),
    );
  }

  String ss=CashHelper.getData(key: 'token');


  sendMessage()async{
    
    var response =
    await
    DioHelper.postData(url: 'addToken',
        data:{
      'device_Token':'kslksmdlakfapd'
        },

        token: ss
    );
    print(response);
    ScaffoldMessenger.of(context)
        .showSnackBar(new SnackBar(content: Text('The order has been received. Thank you for dealing with us')));

  }

  }






























