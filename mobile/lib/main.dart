import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main(){WidgetsFlutterBinding.ensureInitialized();runApp(const TouristSafetyApp());}
class TouristSafetyApp extends StatelessWidget{const TouristSafetyApp({super.key});@override Widget build(BuildContext context)=>MaterialApp(title:'TouristSafe NE',debugShowCheckedModeBanner:false,theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xFF0B6E4F),brightness:Brightness.light),scaffoldBackgroundColor:const Color(0xFFF7FAF9),fontFamily:'sans-serif'),home:const EntryPoint());}
class EntryPoint extends StatefulWidget{const EntryPoint({super.key});@override State<EntryPoint> createState()=>_EntryPointState();}
class _EntryPointState extends State<EntryPoint>{bool loading=true;bool logged=false;@override void initState(){super.initState();SharedPreferences.getInstance().then((p){setState((){logged=p.getString('token')!=null;loading=false;});});}@override Widget build(BuildContext c)=>loading?const Scaffold(body:Center(child:CircularProgressIndicator())):logged?const HomeScreen():const AuthScreen();}
