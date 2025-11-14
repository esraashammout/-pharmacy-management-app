
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/Favorite/cubit1/cubit.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/bottom.dart';
import 'package:localizations_test_app/browse/browsedrugModel.dart';
import 'package:localizations_test_app/browse/cubit/cubit.dart';
import 'package:localizations_test_app/browse/cubit/states.dart';
import '../Drug/cubit.dart';
import '../animation/RotattionTranition.dart';
import 'cubit1/states.dart';
class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});
  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}
class _FavoriteScreenState extends State<FavoriteScreen> {

  int cartNumber = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.blue.shade200,
        title: Text("Our favorite".tr(context),
          style: GoogleFonts.carattere(
              fontWeight: FontWeight.bold,
              color: Colors.black
          ),
        ),
        leading: IconButton(icon: Icon(
            Icons.arrow_back_ios_new_sharp
        ), onPressed: () {
          Navigator.of(context).push(RotateTranition(page:bottom(),));
        },),
      ),
      body: SingleChildScrollView(
        child: Column(
            children:
            [
              SizedBox(height: 10.0,),
              Row(
                children: [
              BlocProvider(
                create: (BuildContext context) =>
                PhermacyBrowseDrugCubit()
                  ..getFavorite(),
                child: BlocConsumer<PhermacyBrowseDrugCubit, PhermacyBrowseDrugStates>(
                  listener: (context, state) {
                    if (state is PhermacySuccessFavorite2State) {
                      print(state.toString());
                    }
                  },
                  builder: (context, state) {
                    if (state is PhermacySuccessFavorite2State) {
                      final add2model = state.add2model;
                      if (add2model != null && add2model.data != null) {
                        return ConditionalBuilder(
                          condition: state is! PhermacyErrorFavorite2State,
                          builder: (context) => Expanded(
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: ClampingScrollPhysics(),
                              itemBuilder: (context, index) => drugFavorite(add2model.data![index]),
                              separatorBuilder: (BuildContext context, int index) {
                                return const Divider(
                                  thickness: 1,
                                );
                              },
                              itemCount: add2model.data!.length,
                            ),
                          ),
                          fallback: (context) => Center(child: CircularProgressIndicator()),
                        );
                      }
                    }
                    // Add a default return statement or wrap with a Container.
                    return Container();
                  },

                ),


    ),
    ]
    ),
        ]
    ),
    ),
    );

  }

  Widget drugFavorite ( model){
    var numberController=TextEditingController();
    bool swithB=false;
    bool isdone=false;
    return Row(
      children: [
        Draggable(
          data: 1,
          feedback: Image.network(
            "https://i.pinimg.com/564x/fb/4d/1a/fb4d1ab07e346816cbee6fb100a346d4.jpg",
            height: 100,
          ),
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Image.network("https://i.pinimg.com/564x/44/c8/0e/44c80eb6ef9fc2b1c9493be7ad302ac9.jpg"),
            ),
          ),
        ),
        SizedBox(width: 10.0),
        Container(
          height: 100.0,
          width: 100.0,
          child: Text(model.commercialName.toString(),
            style: TextStyle(fontWeight: FontWeight.bold,

                fontSize: 20.0,
                color: Colors.black),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: 10.0,),
        Expanded(
          child: ListView(
              shrinkWrap: true,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child:   ExpansionTile(title:Text(
                      "details".tr(context),style: TextStyle(color:Colors.red.shade200)),
                    backgroundColor: Colors.blue.shade100,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Align(
                            alignment: Alignment.topLeft,
                            child:
                            Center(
                              child: Column(
                                children: [
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text('scientificName:',
                                          style: TextStyle(color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(model.commercialName.toString(),
                                          style: TextStyle(color:Colors.black),),
                                      ],
                                    ),
                                  ),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text('commercialName:',
                                          style: TextStyle(color: Colors.blue,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(model.commercialName.toString(),
                                          style: TextStyle(color:Colors.blue),),
                                      ],
                                    ),
                                  ),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text('manufacturer:',
                                          style: TextStyle(color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(model.manufacturer.toString(),
                                          style: TextStyle(color:Colors.green),),
                                      ],
                                    ),
                                  ),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text('quantity:',
                                          style: TextStyle(color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(model.quantity.toString(),
                                          style: TextStyle(color:Colors.pink),),
                                      ],
                                    ),
                                  ),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text('price:',
                                          style: TextStyle(color: Colors.orange,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(model.price.toString(),
                                          style: TextStyle(color:Colors.orange),),
                                      ],
                                    ),
                                  ),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Text('expirationDate:',
                                          style: TextStyle(color: Colors.purple,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(model.expirationDate.toString(),
                                          style: TextStyle(color:Colors.purple),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )),
                      )
                    ],
                    onExpansionChanged: (bool expanded){},
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
                Row(children: [
                  IconButton(onPressed:() {},

                    icon:IconButton(
                      onPressed: (){

                       // PhermacyDrugCubit.get(context).changeFavorite(model.id!);

                      },
                      icon: CircleAvatar(
                          radius: 20.0,
                          backgroundColor:Colors.red.shade200,
                          child: Icon( Icons.favorite_border_sharp,color: Colors.white,)),
                    ),),
                ],
                ),
              ]
          ),
        ),
      ],
    );
  }
}
