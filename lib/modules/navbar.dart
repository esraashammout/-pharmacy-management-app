
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/animation/RotattionTranition.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/modules/basic.dart';
import 'package:localizations_test_app/login/login_screen.dart';
import 'package:localizations_test_app/notification1/cubit/cubit.dart';
import 'package:localizations_test_app/notification1/cubit/state.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';
import 'package:localizations_test_app/stateorder/screen.dart';

import '../cubit/locale_cubit.dart';
import '../notification1/model.dart';
import '../sumbit.dart';


class navBar extends StatefulWidget {
  const navBar({super.key});

  @override
  State<navBar> createState() => _navBarState();
}

class _navBarState extends State<navBar> {
  String? selected;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,

              Colors.blue.shade50,
            ]
        ),
      ),
      child: Drawer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white,

                  Colors.blue.shade400,
                ]
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(

                child: CircleAvatar(

                  child: Container(
                    //width: double.infinity,
                    child: ClipOval(

                      child: Image(
                        image:NetworkImage('https://i.pinimg.com/564x/1a/61/2d/1a612ded531462a46e337d54f94e2e41.jpg'),

                        fit: BoxFit.cover,

                      ),
                    ),
                  ),
                ),


              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.notification_add_outlined),
                  title: Text("notifation".tr(context)),
                  onTap: (){
                    showDialog(context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: Colors.blue.shade50,
                        title: Text(
                          "your notification",
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade200,
                          ),
                        ),
                        content: SizedBox(
                          height: 200.0, // Adjust the height as needed
                          width: 300.0, // Adjust the width as needed
                          child: BlocProvider(
                            create: (BuildContext context) => PhermacyNotyCubit()..getNoty(),
                            child: BlocConsumer<PhermacyNotyCubit, PhermacyNotyStates>(
                              listener: (context, state) {},
                              builder: (context, state) {
                                if (state is PhermacySuccessNotyState) {
                                  final notyDrugModel = state.notyDrugModel;
                                  if (notyDrugModel != null &&
                                      notyDrugModel?.notification != null) {
                                    return ListView.separated(

                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        final notification = notyDrugModel.notification![index];
                                        if (notification.title == "Status Order") {
                                          return noty(notification);
                                        } else {
                                          // إرجاع واجهة فارغة أو null إذا كان العنوان ليس "New Order"
                                          return SizedBox.shrink();
                                        }
                                      },
                                      separatorBuilder: (BuildContext context, int index) {
                                        return const Divider(
                                          thickness: 1,
                                        );
                                      },
                                      itemCount: notyDrugModel.notification!
                                          .where((notification) => notification.title == "Status Order")
                                          .length,
                                    );

                                  } else {
                                    return LinearProgressIndicator(
                                      color: Colors.blue.shade200,
                                    );
                                  }
                                } else {
                                  return LinearProgressIndicator(
                                    color: Colors.blue.shade200,
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                        contentPadding: EdgeInsets.zero,
                        actions: [

                          Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.shade200,
                                  blurRadius: 3,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                            height: 40.0,
                            width: 80.0,
                            child: TextButton(
                              onPressed: () {


                                    Navigator.of(context).pushReplacement(
                                      RotateTranition(page: StateOrder()),
                                    );


                              },
                              child: Text(
                                "check",
                                style: TextStyle(color: Colors.white
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                    );
                  },

                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.language),
                  title: Text("language".tr(context)),
                  onTap: (){
                  },
                  trailing:  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: BlocConsumer<LocaleCubit, ChangeLocaleState>(
                        listener: (context, state) {
                          Navigator.of(context).pop();
                        },
                        builder: (context, state) {
                          return DropdownButton<String>(
                            value: state.locale.languageCode,
                            icon: const Icon(Icons.keyboard_arrow_down),
                            items: ['ar', 'en'].map((String items) {
                              return DropdownMenuItem<String>(
                                value: items,
                                child: Text(items),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                context.read<LocaleCubit>().changeLanguage(newValue);
                              }
                            },
                          );
                        },
                      )),
                ),
              ),
              Divider(color: Colors.black26,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.exit_to_app),
                  title: Text("log out".tr(context)),
                  onTap: (){
                    showDialog(context: context,
                        builder: (context)=>AlertDialog(
                          backgroundColor: Colors.blue.shade50,
                       title:Text( "log out".tr(context),
                       style: TextStyle(fontSize: 20.0,
                       fontWeight: FontWeight.bold,
                         color: Colors.blue.shade200,
                       ),
                       ),
                          content: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text("Sure".tr(context),style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),),
                          ),
                          contentPadding: EdgeInsets.zero,
                          actions: [
                            Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.red.shade200, // يمكنك تغيير لون الظل حسب الحاجة
                                    blurRadius: 3, // يمكنك تعديل شدة الاظلال حسب الحاجة
                                    offset: Offset(0, 1), // يمكنك تعديل موقع الظل حسب الحاجة
                                  ),
                                ],
                              ),

                              height:40.0,
                              width:60.0 ,
                              child: TextButton(

                                onPressed: (){
                                Navigator.pop(context);
                              }, child: Text("No".tr(context),style: TextStyle(color: Colors.white),),),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.blue.shade200, // يمكنك تغيير لون الظل حسب الحاجة
                                    blurRadius: 3, // يمكنك تعديل شدة الاظلال حسب الحاجة
                                    offset: Offset(0, 1), // يمكنك تعديل موقع الظل حسب الحاجة
                                  ),
                                ],
                              ),
                              height:40.0,
                              width:60.0 ,
                              child: TextButton(
                                onPressed: (){

CashHelper.clearData(key: 'token').then((value) {
  if(value!){
    Navigator.of(context).pushReplacement(RotateTranition(page: RatingScreen(),));
  }
});

                                  },
                                  child: Text(
                                    "Yes".tr(context),
                                    style: TextStyle(color: Colors.white),
                                  ),

                              ),
                            )
                          ],
                        ),
                    );



                  },

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget noty(NotificationData model){
    return  Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Text(
            "Status Order"
            ,style: TextStyle(
            fontWeight: FontWeight.bold,
          ),),
          Text(
            "The order status has become: sent & paid!"
            ,style: TextStyle(
            fontWeight: FontWeight.bold,
          ),),
        ],
      ),
    );
  }
}

