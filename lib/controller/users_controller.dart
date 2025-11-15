import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UserProvider extends ChangeNotifier {
  List<dynamic> users = [];

  Future<void> fetchUsers() async {
    const url = 'https://randomuser.me/api/?results=100';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final jsonData = jsonDecode(response.body);

    users = jsonData['results'];
    notifyListeners();
  }
}
