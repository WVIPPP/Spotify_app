import 'dart:io';

abstract class FileState {}

class FileInitialState extends FileState {}
class FileLoadingState extends FileState {}
class FileErrorState extends FileState{}
class FileSuccessState extends FileState {
  File audio;
  FileSuccessState({required this.audio});
}
