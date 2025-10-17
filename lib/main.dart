
import 'package:assignmentapp/constants/app_constants.dart';
import 'package:assignmentapp/screens/form_screen.dart';
import 'package:assignmentapp/viewmodels/form_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {

 runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FormViewModel())
      ],
      child: MaterialApp(
        title: AppConstants.appTitle,
        home: FormScreen(),
      ),
    );
  }
}
