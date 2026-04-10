

import 'package:audioplayers/audioplayers.dart';
import 'package:frog_storage_test/data/storage_sdk.dart';

final class HomeViewModel {

  final storageSdk = StorageSdk();
  final  audioPlayer = AudioPlayer();

  void play (String filename) async {
    final url = storageSdk.getUrl(filename);
    await audioPlayer.play(UrlSource(url));
  }
}