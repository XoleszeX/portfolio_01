import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rekturatycjna_app/screens/user_details.dart';

class UserWidget extends StatelessWidget {
  const UserWidget({super.key, required this.name, required this.email, required this.phone, required this.website});
  final String name;
  final String email;
  final String phone;
  final String website;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (ctx) => UserDetails(name: name, email: email, phone: phone, website: website)));
      },
      child: Card(
        margin: EdgeInsets.all(10),
        color: Colors.white10,
        child: Padding(padding: EdgeInsets.all(20),child: Column(
          spacing: 16,
          children: [
            Row(
              spacing: 16,
              children: [
                Icon(Icons.person),
                Text(name,style: GoogleFonts.arsenal().copyWith(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                ),),
              ],
            ),
            Row(
              spacing: 16,
              children: [
                Icon(Icons.alternate_email_outlined),
                Text(email,style: GoogleFonts.arsenal().copyWith(
                    fontSize: 16,
                    color: Colors.white70,
                    fontWeight: FontWeight.bold
                ),),
              ],
            ),
          ],
        ),),
      ),
    );
  }
}
