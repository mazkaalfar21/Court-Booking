import 'package:court_booking/pages/qris_page.dart';
import 'package:court_booking/pages/success_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Choose Payment",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Select your preffed payment method",
                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: () {
                Navigator.push(
                  context,MaterialPageRoute(
                    builder: (context) => BookingSuccess(),
                  ),
                );
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15), // tambah jarak dalam container
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade500,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.wallet,
                                size: 28,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Pay on Location",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "Cash Payment",
                                style: GoogleFonts.poppins(
                                  color: Colors.grey.shade500,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 20,
                        child: Divider(
                          color: Colors.grey.shade500,
                          thickness: 0.5,
                        ),
                      ),
                      Text("Pay with cash when you arrive at the location",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),
                InkWell(
                onTap: () {
                Navigator.push(
                  context,MaterialPageRoute(
                    builder: (context) => QrisPage(),
                  ),
                );
                },
                  child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15), // tambah jarak dalam container
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade500,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.qr_code,
                                size: 28,
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Pay via QRIS",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                "Digital Payment",
                                style: GoogleFonts.poppins(
                                  color: Colors.grey.shade500,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 20,
                        child: Divider(
                          color: Colors.grey.shade500,
                          thickness: 0.5,
                        ),
                      ),
                      Text("Scan QR code to pay instantly with your e-wallet",
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                      ),
                    ],
                  ),
                                ),
                ),
              SizedBox(height: 20,),
            Container(
            width: double.infinity,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(25)
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info),
                SizedBox(width: 8,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Booking Policy",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                      ),
                      ),
                      SizedBox(height: 5,),
                      Text("Your payment method can't be changed after completing the order.",
                      style: GoogleFonts.poppins(fontSize: 13,
                      color: Colors.grey.shade600),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

            ],
          ),
        ),
      ),
    );
  }
}