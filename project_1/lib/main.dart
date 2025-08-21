import 'package:flutter/material.dart';
import 'package:project_1/controller/provider/page2_provider.dart';
import 'package:project_1/controller/provider/page3_provider.dart';
import 'package:project_1/view/page1.dart';
// import 'package:project_1/view/page3.dart';
import 'package:provider/provider.dart';
// import 'package:project_1/page2.dart';
// import 'package:project_1/page3.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Page2Provider()),
        ChangeNotifierProvider(create: (context) => Page3Provider()),
      ],
      child: MaterialApp(
        home: Page1(),
        // home:Page2(),
        // home:Page3(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
