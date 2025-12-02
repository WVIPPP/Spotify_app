import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player_project/cubit/file_cubit/file_state.dart';

class FileCubit extends Cubit<FileState> {
  FileCubit() : super(FileInitialState());

  Future<void> pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles();
      if (result != null) {
        emit(FileSuccessState(audio: File(result.files.first.path!)));
        
      } else {
        throw Exception();
      }
    } catch (e) {
       emit(FileErrorState());
    }
  }
}
