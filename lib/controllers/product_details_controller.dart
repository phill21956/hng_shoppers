import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hng_shoppers/constants/toast.dart';
import 'package:hng_shoppers/controllers/login_controller.dart';
import 'package:hng_shoppers/controllers/sign_up_controller.dart';
import 'package:hng_shoppers/models/cart_model.dart';
import 'package:hng_shoppers/models/error_response_model.dart';
import 'package:hng_shoppers/network/service_call.dart';
import 'package:hng_shoppers/views/bottom_nav_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_details_controller.g.dart';

@riverpod
class ProductDetailsController extends _$ProductDetailsController {
  @override
  void build() {
    // Initial setup if needed
    loadProducts();
  }
  bool isLoading = false;
  int qty = 1;
  int qtyPrice = 0;
  Future<List<Order>>? getOrders = Future.value([]);

  Future<List<Order>>? getOrder() async {
    try {
      final res = await httpGet(
          url: 'orders/getOrders', token: loginResponseModel.token);
      print('Data - ${res.statusCode}-${res.body}');
      if (res.statusCode == 200) {
        var orders = cartItemModelFromJson(res.body);
        return orders.orders;
      } else {
        var responseData = errorResponseModelFromJson(res.body);
        // toast(message: ' ${responseData.message}');
        
      }
      return [];
    } catch (e) {
      print('ddata - $e');
      // toast(message: 'An error occurred: $e');
      return [];
    }
  }

  Future<void> addToCart(String id, BuildContext context) async {
    final loginModel = {"productId": id, "quantity": qty};
    try {
      isLoading = true;
      final res = await httpPost(
          url: 'orders/createOrder',
          body: jsonEncode(loginModel),
          token: loginResponseModel.token);
      print('Data - ${res.statusCode}-${res.body}');
      isLoading = false;
      if (res.statusCode == 200) {
        toast(message: 'Order successfully created');
        qty = 1;
        await loadProducts();
       
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const BottomNavigations()),
        );
      } else {
        errorResponseMethod(res);
      }
    } catch (e) {
      isLoading  = false;
      print('ddata - $e');
      toast(message: 'An error occurred: $e');
    }
  }

  deleteOrder(String id) async {
    print('ddata - $id');
    try {
      final res = await httpGet(
        url: 'orders/removeOrder/$id',
        token: loginResponseModel.token,
      );
      print('resData - ${res.statusCode} - ${res.body}');
      if (res.statusCode == 200) {
        toast(message: res.body);
        await loadProducts();
      } else {
        errorResponseMethod(res);
      }
    } catch (e) {
      print('ddata - $e');
      toast(message: 'An error occurred: $e');
    }
  }

  String getPrice(int price) {
    try {
      qtyPrice = price;
      qtyPrice = qty  * price;

      return qtyPrice.toString();
    } catch (e) {
      return 0.toString();
    }
  }

  add() {
    qty += 1;
  }

  remove() {
    if (qty > 1) {
      qty -= 1;
    }
  }

  loadProducts() async {
    getOrders = getOrder();
  }

 
}
