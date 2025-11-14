



import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localizations_test_app/app_localizations.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:localizations_test_app/browse/browse_model.dart';
import 'package:localizations_test_app/phermacy/cubit.dart';
import 'package:localizations_test_app/phermacy/states.dart';
class categoriesWidget extends StatefulWidget {
   const categoriesWidget({super.key});

  @override
  State<categoriesWidget> createState() => _categoriesWidgetState();
}

class _categoriesWidgetState extends State<categoriesWidget> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor:Colors.blue.shade200,
            expandedHeight: 250,
            floating: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CarouselSlider(
                  items:[
                    Image(image: NetworkImage('https://i.pinimg.com/564x/3e/e4/2e/3ee42eac29450706a658b7921f3ebbca.jpg'),width: double.infinity,fit: BoxFit.cover,),
                    Image(image: NetworkImage('https://i.pinimg.com/736x/ea/58/15/ea58153b55d005d98acf8e20dbb5963f.jpg'),width: double.infinity,fit: BoxFit.cover),
                    Image(image: NetworkImage('https://i.pinimg.com/736x/ca/86/76/ca8676d1c114eeb8fe078f32dcd430c7.jpg'),width: double.infinity,fit: BoxFit.cover),
                    Image(image: NetworkImage('https://i.pinimg.com/736x/d7/0f/39/d70f39905b8003395500053832a12fae.jpg'),width: double.infinity,fit: BoxFit.cover),
                  ] ,
                  options: CarouselOptions(
                    height: 250.0,
                    initialPage: 0,
                    enableInfiniteScroll: true,
                    viewportFraction: 1.0,
                    reverse: false,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 2),
                    autoPlayAnimationDuration: Duration(seconds: 1),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    scrollDirection: Axis.horizontal,
                  )),
            ),
            title: Text("Categories",
              style: TextStyle(
                  fontWeight: FontWeight.bold
              ),
            ),),
buildImages(),
        ],
      ),
    );}
Widget buildImages(){
  BrowseModel? browseModel;
   return SliverToBoxAdapter(
    child:  BlocProvider(
      create: (BuildContext context) => PhermacyCubit()..getBrowse(),
      child: BlocConsumer<PhermacyCubit, PhermacyStates>(
        listener: (context, state) {
          if (state is PhermacySuccessBrowseState) {
            print(state.toString());
            setState(() {
              browseModel = state.browseModel;
            });
          }
        },
        builder: (context, state) {
          if (browseModel != null) {
            return GridView.builder(
              shrinkWrap: true,
              itemBuilder: (context, index) => build1(browseModel!.browses!.data![index]),

              itemCount: browseModel!.browses!.data!.length,
              gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),

            );
          } else {
            return CircularProgressIndicator(); // Display a loading indicator while data is being fetched
          }
        },
      ),
    ),
  );}
  Widget build1(DataBrowse model) {
    return  Padding(
      padding:  EdgeInsets.all(10.0),
      child: GestureDetector(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50.0),
          child: Container(
            color:Colors.blue.withOpacity(.4),
            child:  Padding(
              padding: EdgeInsets.all(10.0),
              child: Center(
                child: Text(
                  model.classN.toString(),
                  style: TextStyle(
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
          // Navigator.of(cont).push(RotateTranition(page:BasicWidget(),));
        },
      ),
    );
  }
}

