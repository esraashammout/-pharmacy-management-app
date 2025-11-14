import 'package:anim_search_bar/anim_search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:localizations_test_app/Search/search_model.dart';
import 'package:localizations_test_app/app_localizations.dart';

import 'cubit/cubit.dart';
import 'cubit/states.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>  {
  @override
  Widget build(BuildContext context) {
    var formKey=GlobalKey<FormState>();
    var searchController=TextEditingController();
    return BlocProvider(create:  (BuildContext context)=>PhermacySearchCubit(),
    child: BlocConsumer<PhermacySearchCubit,PhermacySearchStates>(
        listener: (context, state) {

          if (state is PhermacySearchSuccessState) {
            if (state.searchModel != null && state.searchModel.searchResults != null) {
              if (state.searchModel.searchResults!.isEmpty) {

                print(state.searchModel.searchResults.toString());
              }
            } else {
              Text(state.searchModel.searchResults.toString());
              // Handle the case where either searchModel or searchResults is null
              // You may want to log an error, show a message, or take appropriate action.
              ScaffoldMessenger.of(context)
                  .showSnackBar(new SnackBar(content: Text('Not Found')));
            }
          }
        },
      builder: (context,state){
        return Scaffold(
          appBar:  AppBar(
              backgroundColor: Colors.blue.shade200,

            ),
        body: Form(
        key: formKey,
        child: Container(
          decoration:  BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                 // Colors.red[200]!,
                  Colors.blue.shade200,

                  Colors.white,
                  Colors.white,

                  Colors.blue.shade100,
                  Colors.blue.shade100,
                  Colors.white,

                ]
            ),
          ),
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9),
            child: Column(
            children: [
             // Icon(Icons.search,size: 100,color: Colors.grey,),
              SizedBox(height: 150.0,),
              Text(
                "Welcomsearch".tr(context),
                style: GoogleFonts.carattere(
                    fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.black,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child:
                AnimSearchBar(

                  width: 400,
                  textController: searchController,
                  onSuffixTap: () {
                    setState(() {
                      searchController.clear();
                    });
                  },
                  color: Colors.blue[200]!,

                  helpText: "search".tr(context),
                  autoFocus: true,
                  closeSearchOnSuffixTap: true,
                  animationDurationInMilli: 2000,

                  onSubmitted: (String text) {
                    PhermacySearchCubit.get(context).userSearch(commercialName: text);

                  },
                ),



              ),
              SizedBox(height: 10.0,),
              if(state is PhermacySearchLoadingState)
              LinearProgressIndicator(),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final searchResults = PhermacySearchCubit.get(context).searchModel?.searchResults;
                    if (searchResults != null && index < searchResults.length) {
                      return buildSearch(searchResults[index], context);
                    } else {
                      Text(searchResults.toString(),
                      style: TextStyle(fontSize: 23),
                      );
                      print(searchResults);
                      print("nfjvb");
                      // or any other fallback widget
                    }
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return const Divider(
                      thickness: 1,
                    );
                  },
                  itemCount: PhermacySearchCubit.get(context).searchModel?.searchResults?.length ?? 0,
                ),
              ),
            ],
            ),
          ),
        ),

        ),
        );

      } ,
    ),
    );
  }
  Widget buildSearch(model ,context){
    var numberController=TextEditingController();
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
                                        Text(model.scientificName.toString(),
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

              ]
          ),
        ),
      ],
    );
  }
}
