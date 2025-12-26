import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/album_repository.dart';
import 'album_event.dart';
import 'album_state.dart';

class AlbumBloc extends Bloc<AlbumEvent, AlbumState> {
  final AlbumRepository repository;

  AlbumBloc({required this.repository}) : super(AlbumInitialState()) {
    on<LoadAlbumsEvent>(_onLoad);
    on<RefreshAlbumsEvent>(_onRefresh);
  }

  Future<void> _onLoad(LoadAlbumsEvent event, Emitter<AlbumState> emit) async {
    debugPrint('AlbumBloc: Loading albums...');
    emit(AlbumLoadingState());
    try {
      final albums = await repository.loadAlbums();
      // Prepare futures for all photo fetches
      final photoFutures = albums.map((a) => repository.loadPhotos(a.id)).toList();
      final photosList = await Future.wait(photoFutures);
      final Map<int, List<dynamic>> photosMap = {
        for (int i = 0; i < albums.length; i++) albums[i].id: photosList[i]
      };
      debugPrint('AlbumBloc: Loaded albums count: [32m${albums.length}[0m');
      emit(AlbumLoadedState(albums: albums, photosMap: photosMap));
      // optionally refresh in background (fire-and-forget)
      _backgroundRefresh();
    } catch (e) {
      debugPrint('AlbumBloc: Error loading albums: $e');
      emit(AlbumErrorState(e.toString()));
    }
  }

  Future<void> _onRefresh(RefreshAlbumsEvent event, Emitter<AlbumState> emit) async {
    debugPrint('AlbumBloc: Refreshing albums...');
    emit(AlbumLoadingState());
    try {
      final map = await repository.refreshAll();
      final albums = await repository.loadAlbums();
      debugPrint('AlbumBloc: Refreshed albums count: [32m${albums.length}[0m');
      emit(AlbumLoadedState(albums: albums, photosMap: map));
    } catch (e) {
      debugPrint('AlbumBloc: Error refreshing albums: $e');
      emit(AlbumErrorState(e.toString()));
    }
  }

  Future<void> _backgroundRefresh() async {
    try {
      await repository.refreshAll();
    } catch (_) {}
  }
}
