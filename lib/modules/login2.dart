import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'basic.dart';

class login2 extends StatefulWidget {
  const login2({super.key});

  @override
  State<login2> createState() => _login2State();
}

class _login2State extends State<login2> {
  @override
  Widget build(BuildContext context) {
    var emailController=TextEditingController();
    var passwordController=TextEditingController();
    var numberController=TextEditingController();
    var formKey=GlobalKey<FormState>();

    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Stack(
              children:[
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height/1.6,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade200,

                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height/1.6,
                  decoration: BoxDecoration(

                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(70)),
                  ),
                  child: Container(
                    alignment: Alignment.topCenter,
                    child: Image(
                      image: NetworkImage('https://i.pinimg.com/564x/95/2b/bc/952bbce7ac3a28ecf6c3ec9074382bb2.jpg',
                        scale: 0.8,

                      ),
                      height: 360,
                      width: 360,
                    ),
                  ),
                ),

              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/2.666,
                padding: EdgeInsets.only(top: 40,bottom: 30),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white,

                        Colors.blue.shade400,
                      ]
                  ),

                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(70)),

                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      Form(
                        key: formKey,
                        child: Center(
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                const SizedBox(
                                  height: 200.0,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Container(
                                    alignment: Alignment.centerLeft,
                                    child: Text('Welcome Back!',
                                      style: TextStyle(
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.bold,
                                        color: Color.fromARGB(255, 7, 62, 146),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: TextFormField(
                                    keyboardType: TextInputType.number,
                                    controller: numberController,
                                    validator:( value){
                                      if(value!.isEmpty){
                                        return "number must not be empty!";
                                      }
                                      return null;
                                    },

                                    onFieldSubmitted: (value) {
                                    },
                                    onChanged: (String value){
                                    },
                                    decoration: const InputDecoration(

                                      labelText: 'Enter your number',
                                      labelStyle: TextStyle(
                                        color: Color.fromARGB(255, 7, 62, 146),
                                        fontWeight: FontWeight.bold,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.phone_android_outlined,
                                        color: Colors.white,

                                      ),
                                      border: OutlineInputBorder(),

                                    ),
                                  ),
                                ),


                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: TextFormField(
                                    controller: passwordController,
                                    keyboardType: TextInputType.visiblePassword,
                                    obscureText: true,
                                    validator:( value){
                                      if(value!.isEmpty){
                                        return "passward must not be empty!";
                                      }
                                      return null;
                                    },
                                    onFieldSubmitted: (value) {
                                    },
                                    onChanged: (String value){
                                    },
                                    decoration: const InputDecoration(
                                      labelText: 'Enter your password',
                                      labelStyle: TextStyle(
                                        color: Color.fromARGB(255, 7, 62, 146),
                                        fontWeight: FontWeight.bold,
                                      ),
                                      prefixIcon: Icon(
                                        Icons.lock,
                                        color: Colors.white,
                                      ),
                                      suffixIcon: Icon(
                                        Icons.remove_red_eye_outlined,
                                        color: Colors.white, ),
                                      border: OutlineInputBorder(),

                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Container(

                                    width: double.infinity,
                                    color: Colors.white,
                                    child: MaterialButton(
                                      onPressed: (){
                                        if(formKey.currentState!.validate()){
                                          print(emailController.text);
                                          print(passwordController.text);

                                        }
                                        Navigator.push(context,
                                            MaterialPageRoute(builder:
                                                (context)=>BasicWidget(),
                                            )
                                        );
                                        /*  print(emailController.text);
                    print(passwordController.text);*/
                                      },
                                      child: const Text(
                                        'LOGIN',
                                        style: TextStyle(
                                          fontSize: 15.0,
                                          color: Color.fromARGB(255, 7, 62, 146),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
