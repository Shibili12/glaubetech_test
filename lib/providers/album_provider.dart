import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:glaubetech_test/core/network/api_service.dart';
import 'package:glaubetech_test/data/models/album_model.dart';

class AlbumProvider extends ChangeNotifier {
  final ApiService api;
  bool loading = false;
  List<AlbumModel> albums = [];

  AlbumProvider({required this.api});
  Future<void> fetchAlbums() async {
    loading = true;
    notifyListeners();
    try {
      final resp = await api.getAlbumList();
      if (resp.statusCode == 200) {
        final j = jsonDecode(resp.body);
        final list = j as List;
        albums = list.map((e) => AlbumModel.fromJson(e)).toList();
      } else {
        albums = [];
      }
    } catch (e) {
      albums = [];
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
