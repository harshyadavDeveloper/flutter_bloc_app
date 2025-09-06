import 'dart:io';

import 'package:bloc_app_flutter/bloc/image_picker_bloc/bloc/image_picker_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text("Image Picker Bloc"),
      ),
      body: Center(
        child: BlocBuilder<ImagePickerBloc, ImagePickerState>(
            builder: (context, state) {
          return state.imageFile == null
              ? GestureDetector(
                  onTap: () {
                    context.read<ImagePickerBloc>().add(CameraCaptureEvent());
                  },
                  child: const CircleAvatar(
                    child: Icon(Icons.camera),
                  ))
              : Image.file(File(state.imageFile!.path));
        }),
      ),
    );
  }
}
