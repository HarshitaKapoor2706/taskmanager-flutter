import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:taskmanager/tasks.dart';
import 'package:taskmanager/login.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
var kcolorScheme = ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 0, 102, 0),) ;  



void main() async {
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);



runApp(MaterialApp(
  theme: ThemeData().copyWith(
      colorScheme: kcolorScheme,
      appBarTheme: const AppBarTheme().copyWith(
        backgroundColor: kcolorScheme.onPrimaryContainer,
        foregroundColor: kcolorScheme.primaryFixedDim,
      ),
      cardTheme: CardThemeData().copyWith(
        color: kcolorScheme.onSecondary,
       
        margin: EdgeInsets.symmetric( vertical: 8 , horizontal: 15)
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: kcolorScheme.onPrimaryContainer,
        )
      ),
      textTheme: TextTheme().copyWith(
        titleLarge: TextStyle(
          
          fontWeight: FontWeight.bold,
          color: kcolorScheme.onSecondaryContainer,
          fontSize: 20,
            
          ),
          titleMedium: TextStyle(
            fontWeight: FontWeight.normal,
            color:  kcolorScheme.onSecondaryContainer,
            fontSize: 15,
          ),
          
          
          titleSmall: TextStyle(
            fontWeight: FontWeight.normal,
            color: kcolorScheme.onPrimaryContainer,
            fontSize: 10,

          )
        ),
       
      ),
  home: StreamBuilder
  (stream: FirebaseAuth.instance.authStateChanges(), 
  builder: (ctx,snapshot){
    if(snapshot.hasData){
      return const Tasks();
    }
    return const Authscreen();
  }),
));

}