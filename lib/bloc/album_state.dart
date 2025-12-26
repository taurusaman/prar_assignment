import '../data/models/album.dart';
import '../data/models/photo.dart';

abstract class AlbumState {}

class AlbumInitialState extends AlbumState {}

class AlbumLoadingState extends AlbumState {}

class AlbumLoadedState extends AlbumState {
  final List<Album> albums;
  final Map<int, List<dynamic>> photosMap;

  AlbumLoadedState({required this.albums, required this.photosMap});
}

class AlbumErrorState extends AlbumState {
  final String message;
  AlbumErrorState(this.message);
}
