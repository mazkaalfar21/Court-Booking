import 'package:court_booking/pages/order_summary.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Package Duration",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        // automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 20,
        ),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,MaterialPageRoute(
                    builder: (context) => OrderSummary(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(19),
                  border: Border.all(
                    color: Colors.grey,
                    width: 1.3,
                  )
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("1 hour",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600),
                        ),
                        Spacer(),
                        Text("Rp.50.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 15),
                        )
                      ],
                    ),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        Text("Perfect for training",
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                        ),
                        ),
                        Spacer(),
                        Text("per-session",
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 15),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
           separatorBuilder: (context, index) {
            return SizedBox(height: 15,);
           },
            itemCount: 3
        ),
      ),
    );
  }
}