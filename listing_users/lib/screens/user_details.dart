import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class UserDetails extends StatelessWidget {
  const UserDetails({super.key, required this.name, required this.email, required this.phone, required this.website});

  final String name;
  final String email;
  final String phone;
  final String website;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withAlpha(60),
      appBar: AppBar(
        title: Text(name, style: GoogleFonts.arsenal().copyWith(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.bold
        )),
        backgroundColor: Colors.white.withAlpha(80),
      ),
      body: Column(
        spacing: 16,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Email: $email',style: GoogleFonts.arsenal().copyWith(
            color: Colors.white,
            fontSize: 25,
          ),textAlign: TextAlign.center,),
          Text('Phone number: $phone',style: GoogleFonts.arsenal().copyWith(
            color: Colors.white,
            fontSize: 25,
          ),textAlign: TextAlign.center,),
          Text('Website: $website',style: GoogleFonts.arsenal().copyWith(
            color: Colors.white,
            fontSize: 25,
          ),textAlign: TextAlign.center,),
        ],
      ),
    );
  }
}
