

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/Order/model.dart';
import 'package:localizations_test_app/Order/order_details.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/bottom.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';

import '../browse/browsedrugModel.dart';
import '../browse/cubit/cubit.dart';
import '../constant.dart';
import '../main.dart';


class CartPage extends StatelessWidget {
  TextEditingController storecontroller=TextEditingController();
   CartPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
       backgroundColor: Colors.blue.shade200,
        title: Text("Welcome to send order".tr(context),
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
      body:   SingleChildScrollView(

        child: Column(
          children: [
            Container(
              height: 600,
              width: 500,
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
              child: ListView.separated(
              shrinkWrap: true,
              physics: ClampingScrollPhysics(),
              itemBuilder: (context, index) =>
                  drug(myOrders![index],context),
              separatorBuilder: (BuildContext context, int index) {
                return const Divider(
                  thickness: 1,
                );
              },
              itemCount:myOrders!.length,
                  ),
            ),
            Row(
              children: [
                Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                      onPressed: () async {
                        String tt = CashHelper.getData(key: 'token');
                        List<Medicine> medicin = List.generate(myOrders.length, (index) =>
                            Medicine(id: myOrders[index].id, quantity: myOrders[index].quantity));
                          var response =
                          await
                          DioHelper.postData(url: 'createOrder',
                              data: Order(medicines: medicin, storeHousesId: idsss).toJson(),
                              token: tt);
                          print(response);
                          ScaffoldMessenger.of(context)
                              .showSnackBar(new SnackBar(content: Text('The order has been received. Thank you for dealing with us')));
                          myOrders.clear();
                  
                      } ,
                  
                      child: Text('Send Order'.tr(context))),
                ),
              ],
            ),
          ],
        ),
      )
    );
  }


  Widget drug (DataDrug model,context){
    var number1Controller=TextEditingController();
    bool swithB=false;
    idDrugs=model.id!;
    return Row(
      children: [
        Draggable(
          data: 1,
          feedback: Expanded(
            flex: 5,
            child: Image.network(
              "https://i.pinimg.com/564x/44/c8/0e/44c80eb6ef9fc2b1c9493be7ad302ac9.jpg",
              height: 100,
            ),
          ),
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(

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
          child: Center(
            child: Text(model.commercialName.toString(),
              style: TextStyle(fontWeight: FontWeight.bold,


                  fontSize: 20.0,
                  color: Colors.black),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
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

                                ],
                              ),
                            )),
                      )
                    ],
                    onExpansionChanged: (bool expanded){},
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),

              ]
          ),
        ),
      ],
    );
  }
}
