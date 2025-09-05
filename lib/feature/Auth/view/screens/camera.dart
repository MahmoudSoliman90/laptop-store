import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class camera extends StatefulWidget {
   camera({super.key});

  @override
  State<camera> createState() => _cameraState();
}

class _cameraState extends State<camera> {
  final picker = ImagePicker();
  addImages(){
    final image = picker.pickImage(source: ImageSource.camera);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          IconButton(onPressed: (){
            addImages();
          }, icon: Icon(Icons.camera)),

        ],
      ),
    );
  }
}
