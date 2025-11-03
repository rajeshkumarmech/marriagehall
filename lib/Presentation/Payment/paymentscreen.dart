import 'package:flutter/material.dart';
import 'package:marriagehallbooking/Presentation/Home/Homescreen.dart';
import 'package:marriagehallbooking/Utils/app_text_style.dart';

class FavoriteData {
  static List<Item> favoriteItems = [];
}

class PaymentScreen extends StatelessWidget {
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final String slot;
  final int totalPrice;

  const PaymentScreen({
    super.key,
    required this.checkInDate,
    required this.checkOutDate,
    required this.slot,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    final favorites = FavoriteData.favoriteItems;
    final size = MediaQuery.of(context).size;
    final nights = checkOutDate.difference(checkInDate).inDays + 1;
    final taxes = totalPrice * 0.10;
    final grandTotal = totalPrice + taxes;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Payment', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🏨 Hotel/Hall Details
            if (favorites.isNotEmpty)
              Container(
                margin: EdgeInsets.only(bottom: size.height * 0.02),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                      child: Image.asset(
                        favorites.first.rightCornerImageUrl,
                        height: size.height * 0.12,
                        width: size.width * 0.3,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              favorites.first.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              favorites.first.subtitle,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 13),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text(
                                  "₹${favorites.first.price} /day",
                                  style: const TextStyle(
                                      color: Colors.green,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                                Spacer(),
                                Text(
                                  "${favorites.first.rating}",
                                  style: const TextStyle(
                                      color: Colors.green,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            SizedBox(height: size.height * 0.02),

            // 🗓 Check-in / Check-out
            const Text(
              "Booking Summary",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: size.height * 0.015),
            _infoRow("Check-in",
                "${checkInDate.day}/${checkInDate.month}/${checkInDate.year}"),
            _infoRow("Check-out",
                "${checkOutDate.day}/${checkOutDate.month}/${checkOutDate.year}"),
            _infoRow("Slot Selected", slot),

            SizedBox(height: size.height * 0.03),

            // 💰 Price Details
            const Text(
              "Payment Details",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: size.height * 0.015),
            _priceRow("$nights Days", "₹${totalPrice.toStringAsFixed(2)}"),
            // _priceRow("Taxes & Fees (10%)", "₹${taxes.toStringAsFixed(2)}"),
            const Divider(thickness: 1),
            _priceRow("Total", "₹${grandTotal.toStringAsFixed(2)}",
                isBold: true),

            SizedBox(height: size.height * 0.04),

            // 💳 Payment Card UI
            // Container(
            //   padding: const EdgeInsets.all(16),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(16),
            //     color: Colors.white,
            //     border: Border.all(color: Colors.grey.shade300),
            //   ),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: const [
            //       Row(
            //         children: [
            //           Icon(Icons.credit_card, color: Colors.orange, size: 28),
            //           SizedBox(width: 8),
            //           Text(
            //             "**** **** **** 4679",
            //             style: TextStyle(fontSize: 16),
            //           ),
            //         ],
            //       ),
            //       Text("Change",
            //           style: TextStyle(
            //               color: Colors.green, fontWeight: FontWeight.w600)),
            //     ],
            //   ),
            // ),

            SizedBox(height: size.height * 0.05),
          ],
        ),
      ),

      // ✅ Confirm Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            minimumSize: Size(double.infinity, size.height * 0.07),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () {
            _showCustomDialog(context);
          },
          child: const Text(
            "Confirm Payment",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 15)),
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                color: Colors.black87,
                fontSize: 15,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              )),
          Text(amount,
              style: TextStyle(
                color: isBold ? Colors.green : Colors.black87,
                fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
                fontSize: 15,
              )),
        ],
      ),
    );
  }

  _showCustomDialog(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    showDialog(
      context: context,
      builder: (context) {
        Future.delayed(Duration(seconds: 2), () {
          // First dismiss dialog
          Navigator.of(context).pop();
          // Then navigate to Login screen
        });
        return AlertDialog(
          //title: Text('Your Title Here'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Payment Successful!',
                style: AppTextStyles.poppins(
                  color: Colors.green,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Payment has been processed successfully.',
                style: AppTextStyles.poppins(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          // actions: [
          //   Custombutton(
          //     onTap: () {
          //       Navigator.push(
          //         context,
          //         MaterialPageRoute(builder: (context) => Loginscreen()),
          //       );
          //     },
          //     text: 'Go to Login',
          //     color: Colors.green,
          //     height: size.height * 0.06,
          //     fontsize: 14,
          //     textclr: Colors.white,
          //     fontweight: FontWeight.w600,
          //   ),
          // ],
        );
      },
    );
  }
}
