import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'models/album.dart';
import 'models/photo.dart';

class RemoteApiCall {
  final _base = 'https://jsonplaceholder.typicode.com';

  Future<List<Album>> fetchAlbums() async {
    final res = await http.get(Uri.parse('$_base/albums'));
    debugPrint('API Response from fetch album is: Status ${res.statusCode}');
    debugPrint('API Response from fetch album is: Body ${res.body.substring(0, res.body.length > 200 ? 200 : res.body.length)}');
    debugPrint('API Response from fetch album is: Headers ${res.headers}');
    if (res.statusCode == 200) {
      final List list = json.decode(res.body) as List;
      return list.map((e) => Album.fromJson(e)).toList();
    }
    throw Exception('Failed to load albums');
  }

  Future<List<PhotoObject>> fetchPhotos(int albumId) async {
    final res = await http.get(Uri.parse('$_base/photos?albumId=$albumId'));
    debugPrint('API Response From fetch photos is: Status here is ${res.statusCode}');
    debugPrint('API Response from fetch photos is: Body here is ${res.body.substring(0, res.body.length > 200 ? 200 : res.body.length)}');
    debugPrint('API Response from fetch photos is: Headers here is ${res.headers}');
    if (res.statusCode == 200) {
      final List list = json.decode(res.body) as List;
      return list.map((e) => PhotoObject.fromJson(e)).toList();
    }
    throw Exception('Failed to load photos for album $albumId');
  }
}
