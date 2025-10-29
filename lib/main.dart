import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/firebase_options.dart';
import 'package:testestore/models/groupList.dart';
import 'package:testestore/models/personList.dart';
import 'package:testestore/pages/addGroup.dart';
import 'package:testestore/pages/addPerson.dart';
import 'package:testestore/pages/groupPersonsPage.dart';
import 'package:testestore/pages/tabPage.dart';
import 'package:testestore/utils/appRoutes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Personlist()),
        ChangeNotifierProvider(create: (_) => Grouplist()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Store Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        ),
        initialRoute: '/',
        routes: {
          Approutes.HOMEPAGE: (contex) => Tabpage(),
          Approutes.ADDPAGE: (context) => Addperson(),
          Approutes.ADDGROUPPAGE: (context) => Addgroup(),
          Approutes.GROUPPERSONSPAGE: (context) => Grouppersonspage(),
        },
      ),
    );
  }
}
