
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/Search/search_screen.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/browse/categories.dart';
import 'package:localizations_test_app/constant.dart';
import 'package:localizations_test_app/orders/drugs.dart';
import 'package:localizations_test_app/phermacy/bbbb.dart';
import 'package:localizations_test_app/stateorder/screen.dart';
import 'package:localizations_test_app/storeDrug/screenn.dart';
import '../Store/cubit.dart';
import '../Store/states.dart';
import '../Store/store_model.dart';
import '../animation/RotattionTranition.dart';
import '../animation/scaleTransition.dart';
import 'navbar.dart';
class modelImage{
  final String image;
  modelImage({
    required this.image,
  });
}
class BasicWidget extends StatefulWidget {
  BasicWidget({super.key});

  @override
  State<BasicWidget> createState() => _basic2State();
}

class _basic2State extends State<BasicWidget>  {
  int index=0;

  StoreModel? storeModel;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
List<modelImage>images=

[
  modelImage(image:'https://i.pinimg.com/564x/5f/fb/51/5ffb51626fb91f7733f0248bfd16d6f1.jpg'

  ),
  modelImage(image:'https://i.pinimg.com/564x/fe/0a/a9/fe0aa9358bfa75709709818fa4d55010.jpg'
  ),
  modelImage(image:'https://i.pinimg.com/736x/e6/76/b2/e676b2670ee48f44487b2564adda578b.jpg'
  ),
  modelImage(image:'https://i.pinimg.com/736x/3d/31/10/3d3110caab2690df0ed0a1e6c5c40dde.jpg'
  ),
  modelImage(image:'https://i.pinimg.com/564x/81/ec/94/81ec94a5eddc48f3618c65103ab57ead.jpg'
  ),
];
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.blue.shade200,
      appBar: AppBar(
        backgroundColor:Color.fromARGB(255, 124, 182, 230),

        title: Text( "App".tr(context),
        style: GoogleFonts.carattere(fontWeight: FontWeight.bold),
        ),
titleSpacing: 10,
      ),
      drawer: navBar(),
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
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(70)),
                  ),
                  child: Container(
                    alignment: Alignment.topCenter,
                    child: Image(
                      image: NetworkImage('https://i.pinimg.com/564x/50/9d/c0/509dc02ca176bdc63704e5c8b5ee8eb4.jpg',
                        scale: 0.8,

                      ),
                      height: 250,
                      width: double.infinity,
                    ),
                  ),
                ),

              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/1.8,
                padding: EdgeInsets.only(top: 40,bottom: 30),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white,
                        Colors.white,
                        
                        Colors.blue.shade400,
                      ]
                  ),

                  borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(70)),

                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Store".tr(context),
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w800,
                        fontSize: 24.0,
                      ),
                      ),
SizedBox(height: 5.0,),
Expanded(
  child:   Padding(
    padding: const EdgeInsets.all(15.0),
    child: BlocProvider(
      create: (BuildContext context) => PhermacyStoreCubit()..getStore(),
      child: BlocConsumer<PhermacyStoreCubit, PhermacyStoreStates>(
        listener: (context, state) {

          if (state is PhermacySuccessStoreState) {
            print(state.toString());
            setState(() {
              storeModel = state.storeModel;
            });
          }
        },
        builder: (context, state) {
          if (storeModel != null) {
            return ListView.separated(
                itemBuilder: (context,index)=>buildBrowse(images[index],storeModel!.store!.data![index]),

                shrinkWrap: true,

                scrollDirection:Axis.horizontal ,

                separatorBuilder: (context,index)=>SizedBox(width: 10.0,),

                itemCount: 5);
          } else {
            return  LinearProgressIndicator(
              color: Colors.blue.shade100,
            ); // Display a loading indicator while data is being fetched
          }
        },

      ),
    ),
  ),
),
                      SizedBox(height: 10,),
                      Text("welcome".tr(context),
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w800,
                          color: Colors.blue,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: GestureDetector(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(30.0),
                                    child: Container(
                                      height: 100,
                                      width: 150,
                                      color:Colors.blue.shade200,
                                      child:  Padding(
                                        padding: EdgeInsets.all(15.0),
                                        child: Center(
                                          child: Text(
                                              "home1".tr(context),
                                            style: GoogleFonts.dmSerifDisplay(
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
                                    Navigator.of(context).push(RotateTranition(page:browse(),));


                                  },
                                ),
                              ),

                        //  Icon(Icons.shopping_cart_outlined,size: 130,color: Colors.white,),
Spacer(),
                              Padding(
                                padding:  EdgeInsets.all(10.0),
                                child: GestureDetector(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(30.0),
                                    child: Container(
                                      height: 100,
                                      width: 150,
                                      color:Colors.blue.shade200,
                                      child:  Padding(
                                        padding: EdgeInsets.all(15.0),
                                        child: Center(
                                          child: Text(
                                            "Checkorder".tr(context),
                                            style: GoogleFonts.dmSerifDisplay(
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
                                    Navigator.of(context).push(RotateTranition(page:StateOrder(),));
                                  },
                                ),
                              ),
                            ],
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
  Widget buildBrowse(modelImage images,Data model){
    idStore=model.id!;
return GestureDetector(
  onTap: (){
    idsss=model.id!;
    Navigator.of(context).push(RotateTranition(page:StoreDrugScren(),));
  },
  child: Stack(
    alignment: AlignmentDirectional.bottomCenter,
    children: [
      Container(
        height: 140,
        width: 100,
        decoration: new BoxDecoration(
          image: new DecorationImage(
              fit: BoxFit.cover,
              colorFilter: new ColorFilter.mode(Colors.blue.withOpacity(0.5), BlendMode.dstIn),
              image: NetworkImage('${images.image}',
              )
          ),
        ),
      ),
      Container(
          color: Colors.blue.withOpacity(.4),
          width: 100,
          height: 55,
          child: Center(
            child: Text(

              model.name.toString(),

              textAlign: TextAlign.center,

              maxLines: 1,

              overflow: TextOverflow.ellipsis,

              style: GoogleFonts.b612(
            color: Colors.white,
                fontWeight: FontWeight.bold,
  fontSize: 20
              ),



            ),
          )

      )

    ],

  ),
);
}
}
