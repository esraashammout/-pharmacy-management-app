
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/Favorite/cubit1/cubit.dart';
import 'package:localizations_test_app/app_localizations.dart';

import '../Drug/cubit.dart';
import '../Drug/drug_model.dart';
import '../Drug/state.dart';
import '../Store/states.dart';
import '../constant.dart';
import '../login/cubit/cubit.dart';

class drugsWidget extends StatefulWidget {
  const drugsWidget({super.key});

  @override
  State<drugsWidget> createState() => _drugsWidgetState();
}

class _drugsWidgetState extends State<drugsWidget> {

  var formKey=GlobalKey<FormState>();
  int cartNumber = 0;
  bool _isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.blue.shade200,
      title: Text("Our Drugs".tr(context),
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.white
      ),
      ),
        leading: IconButton(icon: Icon(
          Icons.arrow_back_ios_new_sharp
        ), onPressed: () {
          Navigator.pop(context);
        },),
      ),
      body: SingleChildScrollView(
        child: Column(
            children:
            [
              SizedBox(height: 10.0,),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(children: [
                        IconButton(
                        onPressed: (){

      },
        icon: CircleAvatar(
            radius: 20.0,
            backgroundColor:Colors.blue,
            child: Icon( Icons.add,color: Colors.white,)),
      ),
                    ],


                    ),
                  ),

                  Spacer(),
                  DragTarget(
                    onAccept: (data) {
                      cartNumber += int.parse(data.toString());
                      setState(() {});
                    },
                    builder: (context, candidateData, rejectedData) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 30,
                              width: 30,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade200,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  cartNumber.toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],

              ),

              BlocProvider(
                create: (BuildContext context) =>
                PhermacyDrugCubit()
                  ..getDrug(),
                child: BlocConsumer<PhermacyDrugCubit, PhermacyDrugStates>(
                  listener: (context, state) {
                    if (state is PhermacySuccessDrugState) {
                      print(state.toString());

                    }
                  },
                  builder: (context, state) {
                    if (state is PhermacySuccessDrugState) {
                      final drugModel = state.drugModel;
                      if (drugModel != null && drugModel.drugs != null &&
                          drugModel.drugs!.data != null) {
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: ClampingScrollPhysics(),
                          itemBuilder: (context, index) =>
                              drug(drugModel.drugs!.data![index],context),
                          separatorBuilder: (BuildContext context, int index) {
                            return const Divider(
                              thickness: 1,
                            );
                          },
                          itemCount: drugModel.drugs!.data!.length,
                        );
                      } else {
                        return CircularProgressIndicator(); // Display a loading indicator while data is being fetched
                      }
                    } else {
                      return CircularProgressIndicator(); // Display a loading indicator while waiting for the success state
                    }
                  },
                ),
              ),
            ]
        ),
      ),
    );



  }

  Widget drug (Data model,context){
    var numberController=TextEditingController();
    bool swithB=false;
    bool isdone=false;
    return Row(
      children: [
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
                      },
                      icon: CircleAvatar(
                        radius: 20.0,
                          backgroundColor:Colors.blue,
                          child: Icon( Icons.favorite_border_sharp,color: Colors.white,)),
                    ),),
                  Checkbox(
                    value: _isChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        _isChecked = value!;
                        int id1=model.id!;
                        print(id1);
                      });
                    },
                    activeColor: Colors.blue, // يمكنك استبدال هذا اللون باللون الذي تريده
                  ),
                  Form(
                    key: formKey,
                    child: Expanded(
                      child: TextFormField(
                        keyboardType: TextInputType.number,
                        controller: numberController,
                        onTap: (){
                          // if(formKey.currentState!.validate()){
                          //   PhermacyLoginCubit.get(context).userLogin(
                          //
                          //       quantity: numberController.text,
                          //
                          //   );
                            String quantity=numberController.text;
                            print(numberController.text);
                          },

                        decoration:  InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 1.0,horizontal: 1.0),
                          labelText: "amount".tr(context),
                          labelStyle: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                ),
              ]
          ),
        ),
      ],
    );
  }
}
