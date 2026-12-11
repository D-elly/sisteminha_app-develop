import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../core/ui/styles/colors_app.dart';
import '../register_controller.dart';

class ImageAvatar extends StatefulWidget {
  const ImageAvatar({super.key});

  @override
  State<ImageAvatar> createState() => _ImageAvatarState();
}

class _ImageAvatarState extends State<ImageAvatar> {
  final _image = ValueNotifier<XFile?>(null);

  final _picker = ImagePicker();

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _image.value = image;

      if (!mounted) return;

      context.read<RegisterController>().image = image;
    }
  }

  @override
  void dispose() {
    _image.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 208,
          height: 208,
          decoration: BoxDecoration(
            color: ColorsApp.i.gray200,
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        Container(
          width: 208,
          height: 208,
          padding: const EdgeInsets.all(2),
          child: ValueListenableBuilder(
            valueListenable: _image,
            builder: (_, imageValue, __) {
              return CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: imageValue != null
                    ? FileImage(File(imageValue.path))
                    : null,
                child: imageValue == null
                    ? Icon(
                        Icons.photo_library_outlined,
                        size: 84,
                        color: ColorsApp.i.gray500,
                      )
                    : null,
              );
            },
          ),
        ),
        SizedBox(
          width: 208,
          height: 208,
          child: Align(
            alignment: Alignment.bottomRight,
            child: InkWell(
              onTap: _pickImage,
              borderRadius: BorderRadius.circular(100),
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: ColorsApp.i.primary,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
