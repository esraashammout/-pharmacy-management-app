import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/browse/browse_model.dart';
import 'package:localizations_test_app/browse/cubit/browsedrug.dart';
import 'package:localizations_test_app/phermacy/states.dart';

import '../animation/RotattionTranition.dart';
import '../constant.dart';
import '../modules/basic.dart';
import 'cubit.dart';

class browse extends StatefulWidget {
   browse({super.key});
  @override
  State<browse> createState() => _browseState();
}
class _browseState extends State<browse> {
  BrowseModel? browseModel;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
        backgroundColor: Colors.blue.shade200,
        title: Text(
          "Catergories".tr(context),
        style: GoogleFonts.carattere(
        fontWeight: FontWeight.bold
    ),
    ),
          leading: IconButton(icon: Icon(
              Icons.arrow_back_ios_new_sharp
          ), onPressed: () {
            Navigator.pop(context);
          },),
    ),
     body:
     SingleChildScrollView(
       scrollDirection: Axis.vertical,
       child: Padding( padding: const EdgeInsets.symmetric(horizontal: 20),
         child: Column(

                children: [
            CarouselSlider(
            items:[
           Image(image: NetworkImage('https://i.pinimg.com/564x/2b/ce/5b/2bce5b9dfa35a5bd8c2984a6562eb693.jpg'),width: double.infinity,fit: BoxFit.cover,),
             Image(image: NetworkImage('https://i.pinimg.com/564x/df/66/58/df6658f0c012f4b4c6f9f082525ce3ab.jpg'),width: double.infinity,fit: BoxFit.cover),
             Image(image: NetworkImage('https://i.pinimg.com/736x/ca/86/76/ca8676d1c114eeb8fe078f32dcd430c7.jpg'),width: double.infinity,fit: BoxFit.cover),
             Image(image: NetworkImage('https://i.pinimg.com/564x/d1/f9/36/d1f9360252788272da1e9d5b8bfd8554.jpg'),width: double.infinity,fit: BoxFit.cover),
             ] ,
         options: CarouselOptions(
         height: 250.0,
         initialPage: 0,
         enableInfiniteScroll: true,
         viewportFraction: 1.0,
         reverse: false,
         autoPlay: true,
         autoPlayInterval: Duration(seconds: 2),
         autoPlayAnimationDuration: Duration(seconds: 1),
         autoPlayCurve: Curves.fastOutSlowIn,
         scrollDirection: Axis.horizontal,
         )),
          BlocProvider(
           create: (BuildContext context) => PhermacyCubit()..getBrowse(),
           child: BlocConsumer<PhermacyCubit, PhermacyStates>(
             listener: (context, state) {
               if (state is PhermacySuccessBrowseState) {
                 print(state.toString());
                 setState(() {
                   browseModel = state.browseModel;
                 });
               }
             },
             builder: (context, state) {
               if (browseModel != null) {
                 return GridView.builder(
                   shrinkWrap: true,
                   itemBuilder: (context, index) => build1(browseModel!.browses!.data![index]),

                   physics: ClampingScrollPhysics(),
                   itemCount: browseModel!.browses!.data!.length,
                   gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                     crossAxisCount: 2,
                   ),

                 );
               } else {
                 return CircularProgressIndicator(
                   color: Colors.blue.shade200,
                 ); // Display a loading indicator while data is being fetched
               }
             },
           ),
          ),
         ]
         ),
       ),
     )
    );
  }

  Widget build1(DataBrowse model) {
    nameC=model.classN!;
    return  Padding(
      padding:  EdgeInsets.all(10.0),
      child: GestureDetector(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50.0),
          child: Container(
            color:Colors.blue.withOpacity(.4),
            child:  Padding(
              padding: EdgeInsets.all(10.0),
              child: Center(
                child: Text(
                  model.classN.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        onTap: (){
          id=model.id!;
          Navigator.of(context).push(RotateTranition(page:drugsWidget(),));
        },
      ),
    );
  }
}