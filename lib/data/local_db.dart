import 'package:hive_flutter/hive_flutter.dart';

import 'models/album.dart';
import 'models/photo.dart';

class LocalDb {
  static const _albumsBox = 'albums_box';
  static const _photosBox = 'photos_box';

  static Future<void> init() async {
    await Hive.openBox(_albumsBox);
    await Hive.openBox(_photosBox);
  }

  Future<void> saveAlbums(List<Album> albums) async {
    final box = Hive.box(_albumsBox);
    final list = albums.map((a) => a.toJson()).toList();
    await box.put('albums', list);
  }

  List<Album> getAlbums() {
    final box = Hive.box(_albumsBox);
    final raw = box.get('albums');
    if (raw == null) return [];
    final List list = raw as List;
    return list.map((e) => Album.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> savePhotos(int albumId, List<PhotoObject> photos) async {
    final box = Hive.box(_photosBox);
    final key = 'photos_$albumId';
    final list = photos.map((p) => p.toJson()).toList();
    await box.put(key, list);
  }

  List<PhotoObject> getPhotos(int albumId) {
    final box = Hive.box(_photosBox);
    final key = 'photos_$albumId';
    final raw = box.get(key);
    if (raw == null) return [];
    final List list = raw as List;
    return list.map((e) => PhotoObject.fromJson(Map<String, dynamic>.from(e))).toList();
  }
}
