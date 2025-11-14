import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/login/login_screen.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../register/register_screen.dart';
class modelBoarding{
  final String image;
  final String title;
  final String body;
  modelBoarding({
    required this.image,
    required this.title,
    required this.body,
  });
}
class OnBoardingScreen extends StatefulWidget {
  OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<modelBoarding>boarding=[
    modelBoarding(
      image: 'https://i.pinimg.com/564x/bf/48/85/bf488573b8fd23df083d317817b7b17d.jpg',
      title: 'OUR PROGRAM',
      body: 'It is a program that helps you to order your medicines online to support your pharmacy with a safe and guaranteed medicine ',
    ),
    modelBoarding(
      image: 'https://i.pinimg.com/564x/29/e5/4f/29e54fccc7979b14990c49fcd2c10a84.jpg',
      title: ' Features of our application',
      body: ' It enables you to browse through the categories of medicines, track the status of your order, and add new orders at competitive prices and excellent quality ',
    ),
    modelBoarding(
      image: 'https://i.pinimg.com/564x/34/4d/b6/344db603cba4b3d78aff25eecb17d1a2.jpg',
      title: 'Application facilities',
      body: 'The presence of Arabic and English and the ease of adding your favorite medicine individually to access it whenever you want, in addition to the ability to search for what you want ',
    ),

  ];

  var boardingController=PageController();
  bool isLast=false;
  void sumbit()
  {
    CashHelper.saveData(key:'onbobo', value: true).then((value){
if(value!){
  Navigator.pushAndRemoveUntil(context,
      MaterialPageRoute(builder:
          (context)=>RegisterScreen(),
      ),
          (route){
        return false;
      }
  );
}
    });
  }
  @override
  Widget build(BuildContext context) {

    return Container(
      color: Color.fromARGB(255, 124, 182, 230) ,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.0,

          actions: [
            TextButton(onPressed:sumbit,
              child: Text('SKIPE',
                style: GoogleFonts.carattere(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade400
                ),
              ),
            ),
          ],
        ),
        body:Container(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: boardingController,
                    onPageChanged: (int index){
                      if(index==boarding.length-1){
                        setState(() {
                          isLast=true;
                        });
                        print('Last');
                      }
                      else
                      {
                        setState(() {
                          isLast=false;
                        });
                      }
                    },
                    itemBuilder: (context,index)=>buildBoarding(boarding[index]),
                    itemCount: boarding.length,
                  ),
                ),
                SizedBox(height: 30.0),
                Row(
                  children: [
                    SmoothPageIndicator(controller: boardingController,
                        effect: ExpandingDotsEffect(
                          dotColor: Colors.grey,
                          dotHeight: 10.0,
                          activeDotColor: Colors.blue.shade400,
                          expansionFactor: 5.0,
                          dotWidth: 10.0,
                          spacing: 7.0,
                        ),
                        count: boarding.length),
                    Spacer(),
                    FloatingActionButton(
                      onPressed: (){
                        if(isLast){
                         sumbit();
                        }
                        else{
                          boardingController.nextPage(
                              duration: Duration(
                                milliseconds: 750,
                              ),
                              curve: Curves.fastOutSlowIn
                          );}

                      },
                      backgroundColor: Colors.blue.shade400,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,

                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget buildBoarding(modelBoarding model)=>Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: Image(image:NetworkImage('${model.image}'

      ),

      )),
      SizedBox(height: 10.0,),
      Text('${model.title}',
        style: GoogleFonts.carattere(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade400
        ),
      ),
      SizedBox(height: 10.0,),
      Text('${model.body}',
      style: GoogleFonts.playfairDisplay(
        fontWeight: FontWeight.bold
      )
      ),

    ],

  );
}
