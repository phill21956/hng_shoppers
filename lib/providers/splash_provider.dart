import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hng_shoppers/views/auth/login.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:http/http.dart' as http;

part 'splash_provider.g.dart';

@riverpod
class SplashController extends _$SplashController {
  @override
  void build() {
    // Initial setup if needed
  }

  void navigateAfterDelay(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignInScreen()),
      );
    });
  }
}

@riverpod
Future<void> activity(Ref ref, BuildContext context) async {
  // Using package:http, we fetch a random activity from the Bored API.
  final response = await http.get(Uri.https('boredapi.com', '/api/activity'));
  // Using dart:convert, we then decode the JSON payload into a Map data structure.
  final json = jsonDecode(response.body) as Map<String, dynamic>;
  // Finally, we convert the Map into an Activity instance.
  Navigator.of(context).push(
    MaterialPageRoute(builder: (context) => SignInScreen()),
  );
}
