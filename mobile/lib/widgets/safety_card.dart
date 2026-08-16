import 'package:flutter/material.dart';
class SafetyCard extends StatelessWidget {
  final int score; final String status;
  const SafetyCard({super.key,required this.score,required this.status});
  @override Widget build(BuildContext context){
    final color=score>=80?Colors.green:score>=50?Colors.orange:Colors.red;
    return Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(color:color.withOpacity(.10),borderRadius:BorderRadius.circular(24),border:Border.all(color:color.withOpacity(.25))),child:Row(children:[Container(width:64,height:64,decoration:BoxDecoration(color:color.withOpacity(.14),shape:BoxShape.circle),child:Center(child:Text('$score',style:TextStyle(fontSize:22,fontWeight:FontWeight.w800,color:color)))),const SizedBox(width:16),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Safety score',style:TextStyle(fontSize:13,color:Colors.black54)),const SizedBox(height:4),Text(status.toUpperCase(),style:TextStyle(fontSize:18,fontWeight:FontWeight.w800,color:color))])]));
  }
}
