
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
import 'package:localizations_test_app/storeDrug/cubit/model.dart';
import '../../Drug/drug_model.dart';
import '../../constant.dart';
import 'cubit/cubit.dart';
import 'cubit/state.dart';

class StoreDrugScren extends StatefulWidget {
  StoreDrugScren({super.key});
  @override
  State<StoreDrugScren> createState() => _drugsWidgetState();
}
class _drugsWidgetState extends State<StoreDrugScren> {
  late var formKey30;
  late var formKey20;
  DataSroreDrug? model;
  StoreDrugModel? storeDrugModel;
  late int cartNumber;


  @override
  void initState() {
    formKey30=GlobalKey<FormState>();
    formKey20=GlobalKey<FormState>();
    cartNumber = 0;
  }

  @override
  void dispose() {
    super.dispose();
  }


  var ammountController=TextEditingController();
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
                    PhermacyStoreDrugCubit()
                      ..getStoreDrug(),
                    child: BlocConsumer<PhermacyStoreDrugCubit, PhermacyStoreDrugStates>(
                        listener: (context, state) {

                        },
                        builder: (context, state) {
                          if (state is PhermacyStoreDrugSuccessState) {
                            final storeDrugModel = state.storeDrugModel;
                            List<TextEditingController> contollerrs = List.generate(
                                storeDrugModel!.drugs!.data!.length, (index) =>
                                TextEditingController());
                            if (storeDrugModel != null &&
                                storeDrugModel?.drugs != null &&
                                storeDrugModel?.drugs!.data != null) {
                              return ListView.separated(
                                shrinkWrap: true,
                                physics: ClampingScrollPhysics(),
                                itemBuilder: (context, index) =>
                                    drug(storeDrugModel!.drugs!.data![index],
                                        context, contollerrs[index]),
                                separatorBuilder: (BuildContext context, int index) {
                                  return const Divider(
                                    thickness: 1,
                                  );
                                },
                                itemCount: storeDrugModel!.drugs
                                !.data!.length,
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

  Widget drug (DataSroreDrug model,context,TextEditingController controller){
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

                  SizedBox(
                    width: 50,
                    child: TextField(
                      controller:controller ,

                    ),
                  )
                  ,
                  IconButton(onPressed:() {
                    if(controller.text.isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(new SnackBar(content: Text('Please Enter the Quantity')));
                    }
                    else {
                      if(
                      int.parse(controller.text) > model.quantity!
                      )  {
                        ScaffoldMessenger.of(context).showSnackBar(new SnackBar(content: Text('Please Enter Quantity less')));
                      }
                      else {

                        myOrders.add(DataDrug(
                            id: model.id,
                            quantity:int.parse(controller.text),
                            commercialName: model.commercialName
                        ));
                      }
                    }


                  },
                    icon:CircleAvatar(
                        radius: 20.0,
                        backgroundColor: Colors.white,
                        child: Icon( Icons.add_shopping_cart)),),


                ],
                ),
              ]
          ),
        ),
      ],
    );
  }
}
