import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:localizations_test_app/Favorite/favoritescreen.dart';
import 'package:localizations_test_app/Search/search_screen.dart';
import 'package:localizations_test_app/bottom.dart';
import 'package:localizations_test_app/browse/browsedrugModel.dart';
import 'package:localizations_test_app/browse/categories.dart';
import 'package:localizations_test_app/constant.dart';
import 'package:localizations_test_app/cubit/locale_cubit.dart';
import 'package:localizations_test_app/login/login_screen.dart';
import 'package:localizations_test_app/modules/basic.dart';
import 'package:localizations_test_app/modules/onboarding.dart';
import 'package:localizations_test_app/network/remote/dio_helper.dart';
import 'package:localizations_test_app/orders/drugs.dart';
import 'package:localizations_test_app/phermacy/bbbb.dart';
import 'package:localizations_test_app/register/register_screen.dart';
import 'package:localizations_test_app/shared/local/cash_helper.dart';
import 'package:localizations_test_app/stateorder/model.dart';
import 'package:localizations_test_app/stateorder/screen.dart';
import 'package:localizations_test_app/testnoty/test.dart';
import 'add.dart';
import 'app_localizations.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.init();
  await CashHelper.init();
  Widget widget;
  bool onbobo = CashHelper.getData(key: 'onbobo') ?? false; // Provide a default value
  String? token = CashHelper.getData(key: 'token');

  if (onbobo) {
    if (token != null) {
      widget = bottom();
    } else {
      widget = LoginIn();
    }
  } else {
    widget = OnBoardingScreen();
  }

  print(onbobo);
  print(token);

  runApp(MyApp(start: widget));
}
class MyApp extends StatelessWidget {
  final Widget start;
  MyApp({ required this.start});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LocaleCubit()..getSavedLanguage(),
        ),
      ],
      child: BlocBuilder<LocaleCubit, ChangeLocaleState>(
        builder: (context, state) {
          return MaterialApp(
            locale: state.locale,
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate
            ],
            localeResolutionCallback: (deviceLocale, supportedLocales) {
              for (var locale in supportedLocales) {
                if (deviceLocale != null &&
                    deviceLocale.languageCode == locale.languageCode) {
                  return deviceLocale;
                }
              }
              return supportedLocales.first;
            },
            debugShowCheckedModeBanner: false,
            home:OnBoardingScreen(),
          );
        },
      ),
    );
  }
}
List<DataDrug> myOrders = [];
List<DataDrug>favorites=[];


