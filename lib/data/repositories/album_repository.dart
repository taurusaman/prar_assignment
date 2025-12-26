import '../local_db.dart';
import '../models/album.dart';
import '../models/photo.dart';
import '../remote_api.dart';

class AlbumRepository {
  final RemoteApiCall remoteApiCall;
  final LocalDb localDb;

  AlbumRepository({required this.remoteApiCall, required this.localDb});

  Future<List<Album>> loadAlbums() async {
    final local = localDb.getAlbums();
    if (local.isNotEmpty) return local;
    final remote = await remoteApiCall.fetchAlbums();
    await localDb.saveAlbums(remote);
    return remote;
  }

  Future<List<PhotoObject>> loadPhotos(int albumId) async {
    final local = localDb.getPhotos(albumId);
    if (local.isNotEmpty) return local;
    final remote = await remoteApiCall.fetchPhotos(albumId);
    await localDb.savePhotos(albumId, remote);
    return remote;
  }

  /// Force-refresh all data from remote and update local cache.
  Future<Map<int, List<PhotoObject>>> refreshAll() async {
    final albums = await remoteApiCall.fetchAlbums();
    await localDb.saveAlbums(albums);
    final Map<int, List<PhotoObject>> map = {};
    for (final a in albums) {
      final photos = await remoteApiCall.fetchPhotos(a.id);
      await localDb.savePhotos(a.id, photos);
      map[a.id] = photos;
    }
    return map;
  }
}
