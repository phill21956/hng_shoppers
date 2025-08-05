import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hng_shoppers/constants/toast.dart';
import 'package:hng_shoppers/models/auth_models/signup_post_model.dart';
import 'package:hng_shoppers/models/error_response_model.dart';
import 'package:hng_shoppers/network/service_call.dart';
import 'package:hng_shoppers/views/auth/login.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sign_up_controller.g.dart';

@riverpod
class SignUpController extends _$SignUpController {
  @override
  void build() {}

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool isLoading = false;

  Future<void> signUp(BuildContext context) async {
    final signUpModel = SignUpPostModel(
      fullname: nameController.value.text,
      email: emailController.value.text,
      password: passwordController.value.text,
    );
    print('res - $signUpModel');
    try {
      isLoading = true;
      final res = await httpPost(
        url: 'user/signUp',
        body: jsonEncode(signUpModel),
      );
      print('signUpData - ${res.statusCode}-${res.body}');
      isLoading = false;
      if (res.statusCode == 201) {
        nameController.clear();
        emailController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        toast(message: 'User successfully created, Login to continue');

        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => SignInScreen()),
        );
      } else {
        errorResponseMethod(res);
      }
    } catch (e) {
      isLoading = false;
      toast(message: 'An error occurred: $e');
    }
  }
}

void errorResponseMethod(res) {
  var responseData = errorResponseModelFromJson(res.body);
  toast(message: 'An error occurred: ${responseData.message}');
}
