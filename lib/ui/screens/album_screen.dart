import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prar/ui/only_ui_screens/first_ui_screen.dart';
import '../../bloc/album_bloc.dart';
import '../../bloc/album_state.dart';
import '../../data/models/album.dart';
import '../widgets/album_row.dart';

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  static const double albumHeight = 260.0;
  late final ScrollController _verticalController;

  @override
  void initState() {
    super.initState();
    _verticalController = ScrollController(initialScrollOffset: 0);
  }

  @override
  void dispose() {
    _verticalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('PRAR Albums'),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.person),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              },
            ),
          ],
        )
        ),
      body: BlocBuilder<AlbumBloc, AlbumState>(
        builder: (context, state) {
          debugPrint('AlbumScreen: Received state: ${state.runtimeType}');
          if (state is AlbumLoadingState || state is AlbumInitialState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AlbumErrorState) {
            debugPrint('AlbumSccreen: Error state isss: ${state.message}');
            return Center(child: Text('Error isss: ${state.message}'));
          }
          final loaded = state as AlbumLoadedState;
          final albums = loaded.albums;
          final photosMap = loaded.photosMap;
          debugPrint('AlbumScreenn: Loaded albums length isss: ${albums.length}');
          if (albums.isEmpty) return const Center(child: Text('No albums'));

          // Use a finite, lazily loaded ListView for albums
          return Scrollbar(
            interactive: true,
            child: ListView.builder(
              controller: _verticalController,
              //itemExtent: albumHeight,
              //itemCount: albums.length,
              //itemCount : 10,
              itemBuilder: (context, index) {
                final album = albums[index];
                final photos = (photosMap[album.id] ?? <dynamic>[]).cast();
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(album.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: albumHeight - 50,
                        child: AlbumRow(photos: photos),
                      ),
                      //Text("These are the listview builder"),
                    ],
                  ),
                );
              },
            ),
          );
      }),
    );
  }
}
