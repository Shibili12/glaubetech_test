import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/network/api_service.dart';
import 'package:glaubetech_test/data/models/country_model.dart';

class CountryProvider extends ChangeNotifier {
  final ApiService api;
  bool loading = false;
  List<Datum> countries = [];

  CountryProvider({required this.api});
  Future<void> fetchCountries() async {
    loading = true;
    notifyListeners();
    try {
      final resp = await api.getCountryList();
      if (resp.statusCode == 200) {
        final j = jsonDecode(resp.body);
        final list = j["data"] as List;
        countries = list.map((e) => Datum.fromJson(e)).toList();
      } else {
        countries = [];
      }
    } catch (e) {
      print(e);
      countries = [];
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
