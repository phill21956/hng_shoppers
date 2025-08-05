import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hng_shoppers/constants/toast.dart';
import 'package:hng_shoppers/controllers/login_controller.dart';
import 'package:hng_shoppers/controllers/sign_up_controller.dart';
import 'package:hng_shoppers/network/service_call.dart';
import 'package:hng_shoppers/views/bottom_nav_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'otp_controller.g.dart';

@riverpod
class OtpController extends _$OtpController {
  @override
  void build() {
    // Initial setup if needed
    startTimer();
  }

  int counter = 60;
  Timer? timer;
  bool isLoading = false;

  Future<void> verifyOtp(String value, BuildContext context) async {
    final otpModel = {"email": loginResponseModel.email, "otp": value};
    print('res - $otpModel');
    try {
      isLoading = true;
      final res = await httpPost(
        url: 'user/verifyOtp',
        body: jsonEncode(otpModel),
      );
      print('Data - ${res.statusCode}-${res.body}');
      isLoading = false;
      if (res.statusCode == 200) {
        toast(message: 'Email successfully verified');

        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const BottomNavigations()),
        );
      } else {
        errorResponseMethod(res);
      }
    } catch (e) {
      isLoading = false;
      toast(message: 'An error occurred: $e');
    }
  }

  Future<void> resentOtp() async {
    final otpModel = {"email": loginResponseModel.email};

    try {
      final res = await httpPost(
        url: 'user/resendOtp',
        body: jsonEncode(otpModel),
      );
      print('Data - ${res.statusCode}-${res.body}');
      if (res.statusCode == 200) {
        toast(message: 'OTP resent successfully, check you email for new otp.');
      } else {
        errorResponseMethod(res);
      }
    } catch (e) {
      toast(message: 'An error occurred: $e');
    }
  }

  void startTimer() {
    counter = 60; // Reset counter
    if (timer == null || !timer!.isActive) {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (timer) {
          if (counter == 0) {
            timer.cancel();
          } else {
            counter--;
          }
        },
      );
    }
  }

  void dispose() {
    timer?.cancel();
  }
}
