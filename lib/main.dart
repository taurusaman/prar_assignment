import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:prar/bloc/album_event.dart';
import 'package:prar/ui/only_ui_screens/first_ui_screen.dart';
import 'data/repositories/album_repository.dart';
import 'data/local_db.dart';
import 'data/remote_api.dart';
import 'bloc/album_bloc.dart';
import 'ui/screens/album_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await LocalDb.init();

  final repo = AlbumRepository(remoteApiCall: RemoteApiCall(), localDb: LocalDb());

  runApp(MyApp(repository: repo));
}

class MyApp extends StatelessWidget {
  final AlbumRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PRAR Assignment',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home:
      //ProfileScreen()
      RepositoryProvider.value(
        value: repository,
        child: BlocProvider(
          create: (_) => AlbumBloc(repository: repository)..add(LoadAlbumsEvent()),
          child: const AlbumScreen(),
        ),
      ),
    );
  }
}
