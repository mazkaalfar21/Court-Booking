import 'package:court_booking/pages/home_page.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(25)
                ),
              ),
              SizedBox(height: 30,),
              Text("Court Booking",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 24),
              ),
              SizedBox(height: 10,),
              Text("Meskipun hujan deras mengguyur kota sejak pagi, Budi tetap pergi ke perpustakaan pusat untuk meminjam buku sejarah guna menyelesaikan tugas akhir kuliahnya tepat waktu",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.grey,
                fontSize: 16),
                ),
                SizedBox(height: 20,),
                CustomButton(
                  textButton: "Start",
                   onPressedButton: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => HomePage()),
                    );
                   }
                   ),
            ],
          ),
        ),
      )
    );
  }
}