import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hng_shoppers/constants/toast.dart';
import 'package:hng_shoppers/controllers/sign_up_controller.dart';
import 'package:hng_shoppers/models/auth_models/login_response_model.dart';
import 'package:hng_shoppers/models/auth_models/login_post_model.dart';
import 'package:hng_shoppers/network/service_call.dart';
import 'package:hng_shoppers/views/auth/otp_page.dart';
import 'package:hng_shoppers/views/bottom_nav_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';


User loginResponseModel = User(email: '', fullname: '', token: '', userid: '');

@riverpod
class LoginController extends _$LoginController {
  @override
  void build() {
    // Initial setup if needed
  }
  bool  isLoading = false;
  TextEditingController loginEmailController = TextEditingController();
  TextEditingController loginPasswordController = TextEditingController();

  Future<void> login(BuildContext context) async {
    final loginModel = LoginPostModel(
      email: loginEmailController.text,
      password: loginPasswordController.text,
    );
    try {
      isLoading = true;
      final res = await httpPost(
        url: 'user/login',
        body: jsonEncode(loginModel),
      );
      print('loginData - ${res.statusCode}-${res.body}');
      isLoading = false;
      if (res.statusCode == 200) {
        var loginResponse = loginModelFromJson(res.body);
        loginResponseModel = loginResponse.user;
        loginEmailController.clear();
        loginPasswordController.clear();
        toast(message: loginResponse.message);
Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const BottomNavigations()),
        );
      } else if (res.statusCode == 403) {
        var loginResponse = loginModelFromJson(res.body);
        loginResponseModel = loginResponse.user;
        loginEmailController.clear();
        loginPasswordController.clear();
        toast(message: loginResponse.message);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const VerificationScreen()),
        );
      } else {
        errorResponseMethod(res);
      }
    } catch (e) {
      isLoading = false;
      print('ddata - $e');
      toast(message: 'An error occurred: $e');
    }
  }


}
