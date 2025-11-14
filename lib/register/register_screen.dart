import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:localizations_test_app/bottom.dart';
import 'package:localizations_test_app/constant.dart';
import 'package:localizations_test_app/login/cubit/cubit.dart';
import 'package:localizations_test_app/login/cubit/states.dart';
import 'package:localizations_test_app/phermacy/bbbb.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';

import '../animation/scaleTransition.dart';
import '../modules/basic.dart';
import '../testnoty/test.dart';
import 'cubit/cubit.dart';
import 'cubit/states.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _LoginInState();
}

class _LoginInState extends State<RegisterScreen> {
  var emailController=TextEditingController();
  var passwordController=TextEditingController();
  var numberController=TextEditingController();
  var formKey=GlobalKey<FormState>();
  TextEditingController username=TextEditingController();
  TextEditingController password=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.bottomCenter,
            colors: [
              // Colors.red[200]!,
              Colors.white,     Colors.blue.shade200,






            ]
        ),
      ),


      child: BlocProvider(
        create: (BuildContext context)=>PhermacyRegisterCubit(),
        child: BlocConsumer<PhermacyRegisterCubit,PhermacyRegisterStates>(
          listener:(context,state){
            if(state is PhermacyRegisterSuccessState){
              if(state.registerModel.status ==1){
                print(state.registerModel.message);
                print(state.registerModel.data[0].token);
                idUser=state.registerModel.data[0].user.id;
                print('Token before saving: ${state.registerModel.data[0].token}');
                CashHelper.saveData(key: 'token', value: state.registerModel.data[0].token).
                then((value)  {
                  // String token=state.loginModel.data[0].token;
                  if(value!){print('Token after saving:');
                  Navigator.pushAndRemoveUntil(context,
                      MaterialPageRoute(builder:
                          (context)=>bottom(),
                      ),
                          (route){
                        return false;
                      }
                  );
                  }
                }
                );

              }}
            else if(state is PhermacyRegisterErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Container(
                        padding: EdgeInsets.all(16),
                        height: 50.0,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Text(
                          "please,Check you information",
                          style: TextStyle(fontSize: 15.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                    ),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                  )
              );
            }
          } ,
          builder:(context,state) {
            return Scaffold(
              backgroundColor: Colors.transparent,

              body: Form(
                key: formKey,
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _icon(),
                        const SizedBox(
                          height: 200.0,
                        ),

                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            controller: emailController,
                            validator:( value){
                              if(value!.isEmpty){
                                return "email must not be empty!";
                              }
                              return null;
                            },

                            onFieldSubmitted: (value) {
                            },
                            onChanged: (String value){
                            },
                            decoration:  InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 1.0,horizontal: 1.0),
                              labelText:"email".tr(context),
                              labelStyle: TextStyle(
                                color: Color.fromARGB(255, 213, 97, 117),
                                fontWeight: FontWeight.bold,
                              ),
                              prefixIcon: Icon(
                                Icons.phone_android_outlined,
                                color: Color.fromARGB(255, 124, 182, 230),

                              ),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0)
                              ),

                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            controller: numberController,

                            onFieldSubmitted: (value) {
                            },
                            onChanged: (String value){
                            },
                            decoration:  InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 1.0,horizontal: 1.0),
                              labelText: "number".tr(context),
                              labelStyle: TextStyle(
                                color: Color.fromARGB(255, 213, 97, 117),
                                fontWeight: FontWeight.bold,
                              ),
                              prefixIcon: Icon(
                                Icons.phone_android_outlined,
                                color: Color.fromARGB(255, 124, 182, 230),
                              ),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0)
                              ),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: TextFormField(

                            controller: passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            obscureText: PhermacyRegisterCubit.get(context).isPasswar,
                            validator:( value){
                              if(value!.isEmpty){
                                return "passward must not be empty!";
                              }
                              return null;
                            },
                            onFieldSubmitted: (value) {
                            },
                            onChanged: (String value){
                            },
                            onTap: (){
                              if(formKey.currentState!.validate()){
                                PhermacyLoginCubit.get(context).userLogin(
                                    email: emailController.text,
                                    mobile: numberController.text,
                                    password: passwordController.text
                                );
                                print(emailController.text);
                              }
                            },
                            decoration:  InputDecoration(
                              contentPadding: EdgeInsets.symmetric(vertical: 1.0,horizontal: 1.0),
                              labelText: "passward".tr(context),
                              labelStyle: TextStyle(
                                color: Color.fromARGB(255, 213, 97, 117),
                                fontWeight: FontWeight.bold,
                              ),
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Color.fromARGB(255, 124, 182, 230),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(PhermacyRegisterCubit.get(context).suffix),
                                onPressed: (){
                                  PhermacyRegisterCubit.get(context).changePasswardVisibility();
                                },
                              ),
                              // suffixIcon: Icon(
                              //   Icons.remove_red_eye_outlined,
                              //   color:Color.fromARGB(255, 124, 182, 230),),
                              border: OutlineInputBorder(  borderRadius: BorderRadius.circular(30.0)),

                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Container(

                            width: 300.0,
                            color: Color.fromARGB(255, 124, 182, 230),
                            child: ConditionalBuilder(
                              condition:state is ! PhermacyLoginLoadingState ,
                              builder: (context)=>MaterialButton(
                                onPressed: (){
                                  if(formKey.currentState!.validate()){
                                    PhermacyRegisterCubit.get(context).userRegister(
                                        email: emailController.text,
                                        mobile: numberController.text,
                                        password: passwordController.text
                                    );
                                    print(emailController.text);
                                  }
                                },
                                child:  Text(
                                  "Register Now ",
                                  style: TextStyle(
                                    fontSize: 15.0,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              fallback: (context)=>
                                  Center(child: CircularProgressIndicator()),
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            );
          },

        ),
      ),
    );
  }
  Widget _icon(){

    return Container(


    );





  }
}