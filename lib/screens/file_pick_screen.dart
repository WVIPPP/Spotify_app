import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player_project/cubit/file_cubit/file_cubit.dart';

class FilePickScreen extends StatelessWidget {
  const FilePickScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          
          children: [
            SizedBox(height: 80,),
            InkWell(
              onTap: () {
                context.read<FileCubit>().pickFile();
              },
              child: Container(
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(Icons.download),
              ),
            ),

            SizedBox(height: 70,),
            SizedBox(
              height: 100,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios_new))),
                  SizedBox(width: 40,),
                IconButton(onPressed: (){}, icon: Icon(Icons.play_arrow)),
                  SizedBox(width: 40,),
                  IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios))
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}