import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';



class StripePaymentController extends GetxController {
  RxBool isCardComplete = false.obs;
  RxBool isLoader = false.obs;
  // Future<void> createStripeTokenAndSendToBackend({
  //   required BuildContext context,
  //   required String total,
  //   required String id,
  // }) async {
  //   try {
  //     // Step 1: Create token from CardFormField
  //     final paymentMethod = await Stripe.instance.createPaymentMethod(
  //       params: PaymentMethodParams.card(paymentMethodData: PaymentMethodData()),
  //     );
  //
  //     final token = paymentMethod.id;
  //     debugPrint("✅ Token ID: $token");
  //
  //     // Step 2: Call your backend API with token and amount
  //     await makePaymentAPI(
  //       {
  //         "booking_id": id.toString(),
  //         "amount": total.toString(),
  //         "stripeToken": token.toString(),
  //       },
  //       id: id,
  //       amount: total.toString(),
  //       stripeToken: token,
  //     ).then((value) {
  //       if(value ==true){
  //         showDialog(
  //           context: context,
  //           builder: (_) =>
  //            AlertDialog(
  //             content: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Icon(Icons.check_circle, color: Colors.green, size: 100),
  //                 SizedBox(height: 10),
  //                 appText("Payment has been done Successfully",textAlign: TextAlign.center),
  //               ],
  //             ),
  //           ),
  //         );
  //       }else{
  //         showDialog(
  //           context: context,
  //           builder: (_) =>
  //           const AlertDialog(
  //             content: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Icon(Icons.cancel_sharp, color: Colors.red, size: 100),
  //                 SizedBox(height: 10),
  //                 Text("Your payment was not completed. Please try again."),
  //               ],
  //             ),
  //           ),
  //         );
  //       }
  //
  //     },);
  //
  //     // Step 3: Show success dialog
  //
  //   } catch (e) {
  //     debugPrint("❌ Error: $e");
  //     // ScaffoldMessenger.of(context).showSnackBar(
  //     //   SnackBar(content: Text('Error: $e')),
  //     // );
  //   }
  // }
// inside StripePaymentController


  // Future<bool> makePaymentAPI(Map<String, dynamic> data,
  //     {required String id,required String amount,required dynamic stripeToken}) async
  // {
  //   final SharedPreferences pref = await SharedPreferences. getInstance();
  //   final token = pref. get(PrefKey.authorization);
  //
  //   try {
  //
  //     final response = await httpNetworkService. post(
  //       AppUrl. baseUrl + AppUrl. paymentAPI,
  //       body: data,
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': 'Bearer $token',
  //       },
  //       showLoader: true,
  //       showSnackbarOnError: true,
  //       showSnackbarOnSuccess: false,
  //     );
  //     isLoader.value =false;
  //     // await Future.delayed(const Duration(milliseconds: 500));
  //     Get.close(1);
  //
  //     return true;
  //   } catch (e, s) {
  //     isLoader.value =false;
  //     debugPrint('Login error: $e');
  //     debugPrint('Stack trace: $s');
  //     return false;
  //   }
  // }






  String calculateAmount(String amount) {
    final calculatedAmount = (double.parse(amount) * 100).toInt(); // Convert 630.00 to 63000
    return calculatedAmount.toString();
  }

}


