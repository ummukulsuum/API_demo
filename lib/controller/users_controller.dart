import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/user_model.dart';

class UserProvider extends ChangeNotifier {
  List<Result> users = [];

  Future<void> fetchUsers() async {
    const url = 'https://randomuser.me/api/?results=10';
    final response = await http.get(Uri.parse(url));

    final welcome = Welcome.fromJson(jsonDecode(response.body));

    users = welcome.results;

    notifyListeners();
  }
}
