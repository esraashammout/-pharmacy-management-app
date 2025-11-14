
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/browse/browse_model.dart';
import 'package:localizations_test_app/browse/browsedrugModel.dart';
import 'package:localizations_test_app/browse/cubit/cubit.dart';
import 'package:localizations_test_app/browse/cubit/states.dart';
import 'package:localizations_test_app/main.dart';
import 'package:localizations_test_app/ordercart/request.dart';
import 'package:localizations_test_app/phermacy/bbbb.dart';
import 'package:localizations_test_app/phermacy/states.dart';
import '../../Drug/drug_model.dart';
import '../../constant.dart';

class drugsWidget extends StatefulWidget {
  const drugsWidget({super.key});
  @override
  State<drugsWidget> createState() => _drugsWidgetState();
}
class _drugsWidgetState extends State<drugsWidget> {
  late var formKey3;
  late var formKey2;
  DataBrowse? model;
  BrowesDrugModel? browseDrugModel;
  late int cartNumber;


  @override
  void initState() {
    formKey3=GlobalKey<FormState>();
    formKey2=GlobalKey<FormState>();
    cartNumber = 0;
  }

  @override
  void dispose() {
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(backgroundColor: Colors.blue.shade200,
        title: Text("Our Drugs".tr(context),
          style: GoogleFonts.carattere(
              fontWeight: FontWeight.bold,
              color: Colors.black
          ),
        ),
        leading: IconButton(icon: Icon(
            Icons.arrow_back_ios_new_sharp
        ), onPressed: () {
          Navigator.pop(context);
        },),
      ),
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                // Colors.red[200]!,
                Colors.white,
                Colors.white,
                Colors.blue.shade100,

                Colors.blue.shade200,
              ]
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
              children:
              [
                SizedBox(height: 10.0,),
                Row(
                  children: [

                    DragTarget(

                      builder: (context, candidateData, rejectedData) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),

                        );
                      },
                    ),
                  ],

                ),

                BlocProvider(
                  create: (BuildContext context) =>
                  PhermacyBrowseDrugCubit()
                    ..getBrowseDrug(),
                  child: BlocConsumer<PhermacyBrowseDrugCubit, PhermacyBrowseDrugStates>(
                    listener: (context, state) {
if(state is PhermacyFavoriteSuccessState){
  ScaffoldMessenger.of(context)
      .showSnackBar(new SnackBar(content: Text('The order has been received. Thank you for dealing with us')));
}
                    },
                    builder: (context, state) {
                      if (state is PhermacyBrowseDrugSuccessState) {
                        final browseDrugModel = state.browseDrugModel;



                        if (browseDrugModel != null &&
                            browseDrugModel?.store != null &&
                            browseDrugModel?.store!.data != null) {
                          return ListView.separated(
                            shrinkWrap: true,
                            physics: ClampingScrollPhysics(),
                            itemBuilder: (context, index) =>
                                drug(browseDrugModel!.store!.data![index],
                                    context, ),
                            separatorBuilder: (BuildContext context, int index) {
                              return const Divider(
                                thickness: 1,
                              );
                            },
                            itemCount: browseDrugModel!.store!.data!.length,
                          );
                        }
                        else {
                          return LinearProgressIndicator(
                            color: Colors.blue.shade200,
                          );
                        }
                      }
                      else {
                        return LinearProgressIndicator(
                          color: Colors.blue.shade200,
                        );
                      }
                    })
                ),
              ]
          ),
        ),
      ),
    );



  }

  Widget drug (DataDrug model,context){
    var number1Controller=TextEditingController();
    bool swithB=false;
    return Row(
      children: [
        Draggable(
          data: 1,
          feedback: Image.network(
            "https://i.pinimg.com/564x/44/c8/0e/44c80eb6ef9fc2b1c9493be7ad302ac9.jpg",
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
              child: Image.network("https://i.pinimg.com/564x/44/c8/0e/44c80eb6ef9fc2b1c9493be7ad302ac9.jpg",

              ),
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
                      "details".tr(context),style: TextStyle(color:Colors.redAccent)),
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
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                        children: [
                                          Text('class:',
                                            style: TextStyle(color: Colors.purple,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(nameC,
                                            style: TextStyle(color:Colors.purple),),
                                        ]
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

                  StatefulBuilder(
                    builder: (context,setstate) {
                      return IconButton(onPressed:()
                      {

                        PhermacyBrowseDrugCubit.get(context).changeFavorite(model.id!,context);

                       },
                        icon:CircleAvatar(
                            radius: 25.0,
                            backgroundColor:PhermacyBrowseDrugCubit.get(context).favorites[model.id] ==1
                                ?Colors.red.shade200 :Colors.blue.shade200,
                            child: Icon( Icons.favorite_border_sharp)),);
                    }
                  )
                  ,




                ],
                ),
              ]
          ),
        ),
      ],
    );
  }
}
