import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class AudioPlayersWidget extends StatefulWidget {
  const AudioPlayersWidget({super.key, required this.audioPath});
  final String audioPath;

  @override
  State<AudioPlayersWidget> createState() => _AudioPlayersWidgetState();
}

class _AudioPlayersWidgetState extends State<AudioPlayersWidget> {
late AudioPlayer _audioPlayer = AudioPlayer();



  @override
  void initState() {
    super.initState();
    _audioPlayer.setSourceDeviceFile(widget.audioPath);
  }
  Widget build(BuildContext context) {
    return Scaffold();
  }
}