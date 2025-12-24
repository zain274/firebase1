import 'package:apii/controller/Home_controoler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
       FutureBuilder(
        future: getuser(),
         builder:(context,AsyncSnapshot snapshot){
return 
          ListView.builder(
            itemCount: snapshot.data.length,
             itemBuilder: (context, index) {
          return ListTile(
            title: Text(snapshot.data[index]['name']),
        subtitle: Text(snapshot.data),
            
          );

         });
         
             }
             ),
       
    );
  }
}