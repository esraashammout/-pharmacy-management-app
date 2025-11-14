import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/constant.dart';

import '../bottom.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';
import 'model.dart';

class StateOrder extends StatelessWidget {
  const StateOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade200,
        title: Text("Welcome to State order".tr(context),
          style: GoogleFonts.carattere(
              fontWeight: FontWeight.bold,
              color: Colors.black
          ),
        ),
        leading: IconButton(icon: Icon(
            Icons.arrow_back_ios_new_sharp
        ), onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder:
                  (context)=>bottom(),
              )
          );
        },),


      ),
      body:Padding(
        padding: const EdgeInsets.all(30.0),
        child: Container(
          height: 650,
          width: 900,
          decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://i.pinimg.com/564x/a4/4d/6b/a44d6b3e0c12d021e06d87bfe29a67c6.jpg'), // قم بتغيير اسم الصورة وفقًا لمسار الصورة الخاصة بك
                fit: BoxFit.cover, // يمكنك تعديل هذا حسب الحاجة
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3), // قم بتعديل الشفافية حسب الحاجة
                  BlendMode.dstATop,
                ),)
          ),
          child:  BlocProvider(
            create: (BuildContext context) =>
            OrderCubit()
              ..getOrder(),
            child: BlocConsumer<OrderCubit, OrderStates>(
              listener: (context, state) {
                if (state is OrderSuccessState) {
                  print(state.toString());
                  print(idUser);
                }
              },
              builder: (context, state) {
                if (state is OrderSuccessState) {
                  final storeOrderModel = state.storeOrderModel;
                  if (storeOrderModel != null && storeOrderModel.ordersss != null
                  ) {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: ClampingScrollPhysics(),
                      itemBuilder: (context, index) =>
                          order(storeOrderModel!.ordersss![index],context,index),
                      separatorBuilder: (BuildContext context, int index) {
                        return const Divider(
                          thickness: 1,
                        );
                      },
                      itemCount: storeOrderModel.ordersss!.length,
                    );
                  } else {
                    return LinearProgressIndicator(
                      color: Colors.blue.shade200,
                    ); // Display a loading indicator while data is being fetched
                  }
                } else {
                  return LinearProgressIndicator(
                    color: Colors.blue.shade200,
                  ); // Display a loading indicator while waiting for the success state
                }
              },

            ),
          ),
        ),
      ) ,
    );
  }
  Widget order(OrdersOur model, context,int index){
    return  Row(
      children: [
        Text("Order's Num"
          ,
          style: GoogleFonts.carattere(
              fontWeight: FontWeight.bold,
              fontSize: 30
          ),
        ),
        SizedBox(width: 10.0,),
        Text(model.id.toString()
          ,
          style: GoogleFonts.carattere(
              fontWeight: FontWeight.bold,
              fontSize: 30
          ),
        ),
SizedBox(width: .5,),
        Icon(Icons.arrow_forward_sharp,size: 40,color: Colors.blue.shade200,),
        Spacer(),
        Container(
          height: 40,
          width: 110,


          child: ElevatedButton(
    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue.shade200,),
              onPressed: ()  {
                showDialog(context: context,
                  builder: (context)=>AlertDialog(
                    backgroundColor: Colors.pink.shade50,
                    title:Text( "order's details",
                      style: TextStyle(fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade200,
                      ),
                    ),
                    contentPadding: EdgeInsets.zero,
                    actions: [
                  Center(
                    child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Text('hestoryOrder:',
                          style: TextStyle(color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(model.hestoryOrder.toString(),
                          style: TextStyle(color:Colors.black),),
                      ],
                    ),
                                    ),
                  ),
                Center(
                  child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                  children: [
                  Text('status_order:',
                  style: TextStyle(color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  ),
                  ),
                  Text(model.statusOrder.toString(),
                  style: TextStyle(color:Colors.blue),),
                  ],
                  ),
                  ),
                ),
                Center(
                  child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                  children: [
                  Text('status_paid:',
                  style: TextStyle(color: Colors.green,
                  fontWeight: FontWeight.bold,
                  ),
                  ),
                  Text(model.statusPaid.toString(),
                  style: TextStyle(color:Colors.green),),
                      ],
                    ),
                  ),
                ),

                  ]
                ),
                );
              } ,
              child: Center(
                child: Row(
                  children: [
                    Text('det',style: GoogleFonts.alatsi(
                      color: Colors.black
                    ),),
                    Text('ails',style: GoogleFonts.alatsi(
                        color: Colors.black
                    ),),
                  ],
                ),
              )),
        ),

      ],
    );
  }
}
