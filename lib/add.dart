

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class addScreen extends StatelessWidget {
  //const Drugs({Key? key}) : super(key: key);
  //
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.lightBlue,
        body: Row(children:[
          Column(children: [SizedBox(height:20),Padding(
            padding: const EdgeInsets.symmetric(horizontal: 250),
            child:

            TextFormField(obscureText: true,
              decoration: InputDecoration(
                hintText: "The scientific name",//icon: Icon(Icons.pen),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: Colors.blue
                    //width: 1,

                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: Colors.blue,
                    width: 1,
                  ),
                ),
              ),
            ),),
            SizedBox(height:20),Padding(
              padding: const EdgeInsets.symmetric(horizontal: 250),
              child:
              TextFormField(obscureText: true,
                decoration: InputDecoration(fillColor: Colors.blue,
                  hintText: "Trade Name",//icon: Icon(Icon.Stare),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.blue
                      //width: 1,

                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 1,
                    ),
                  ),
                ),
              ),),
            SizedBox(height:20),Padding(
              padding: const EdgeInsets.symmetric(horizontal: 250),
              child:
              TextFormField(obscureText: true,
                decoration: InputDecoration(
                  hintText: "Quantity",//icon: Icon(Icons.ac_unit),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.blue
                      //width: 1,

                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 1,
                    ),
                  ),
                ),

              ),),
            SizedBox(height:20),Padding(
              padding: const EdgeInsets.symmetric(horizontal: 250),
              child:
              TextFormField(obscureText: true,
                decoration: InputDecoration(
                  hintText: "the price",//icon: Icon(Icons.ac_unit),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.blue,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 1,
                    ),
                  ),
                ),
              ),),]),
          Column(children: [
            SizedBox(height:20),Padding(
              padding: const EdgeInsets.symmetric(horizontal: 250),
              child:
              TextFormField(obscureText: true,
                decoration: InputDecoration(
                  hintText: "the Category",//icon: Icon(Icons.ac_unit),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.blue
                      //width: 1,

                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 1,
                    ),
                  ),
                ),
              ),),
            SizedBox(height:20),
            TextFormField(obscureText: true,
              decoration: InputDecoration(
                hintText: "Expiry date",//icon: Icon(Icons.ac_unit),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(color: Colors.blue
                    //width: 1,

                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: Colors.blue,
                    width: 1,
                  ),
                ),
              ),
            ),
            SizedBox(height:20),Padding(
              padding: const EdgeInsets.symmetric(horizontal: 250),
              child:
              TextFormField(obscureText: true,
                decoration: InputDecoration(fillColor: Colors.blue,
                  hintText: "company",//icon: Icon(Icon.Stare),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.blue
                      //width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 1,
                    ),
                  ),
                ),
              ),),
            SizedBox(height: 20),Padding(
              padding: const EdgeInsets.symmetric(horizontal: 250),
              child:
              MaterialButton(
                elevation: 5,
                color: Colors.blue[400],
                padding: EdgeInsets.symmetric(
                  horizontal: 80,
                  vertical: 20,
                ),
                onPressed: () {

                },
                child: const Text(
                  "add",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
                shape: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),),]),
        ],));
  }

}
////////
