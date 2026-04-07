import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:rekturatycjna_app/widgets/user_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<http.Response> getUsers() async {
    final uri = Uri.https('jsonplaceholder.typicode.com', 'users');
    final res = await http.get(uri, headers: {
      'Content-Type': 'application/json'
    });
    return res;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(60),
      appBar: AppBar(
        title: Text('Users list', style: GoogleFonts.arsenal().copyWith(
          fontSize: 22,
          color: Colors.black,
          fontWeight: FontWeight.bold
        )),
        backgroundColor: Colors.white.withAlpha(80),
      ),
      body: FutureBuilder(future: getUsers(), builder: (BuildContext ctx, snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(
            child: SizedBox(width: 120,height: 120,child: CircularProgressIndicator(),),
          );
        }
        if(!snapshot.hasData || snapshot.data!.body.isEmpty){
          return Center(
            child: Text('No users fount',style: GoogleFonts.arsenal().copyWith(
              color: Colors.black38,
              fontSize: 25,
              fontWeight: FontWeight.bold
            ),),
          );
        }
        else{
          final decoded = json.decode(snapshot.data!.body);
          return RefreshIndicator(onRefresh: getUsers, child: ListView.builder(itemCount: decoded.length,itemBuilder: (ctx,index){

            return UserWidget(
              name: decoded[index]['name'],
              email: decoded[index]['email'], phone: decoded[index]['phone'], website: decoded[index]['website'],
            );
          }));

        }
      }),
    );
  }
}
