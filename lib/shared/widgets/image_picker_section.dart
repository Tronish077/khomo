import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:khomo/core/utils/function_helpers.dart';
import 'package:khomo/core/utils/snackbar_service.dart';
import 'package:khomo/features/properties/shared/widgets/minor_widgets.dart';
import 'package:khomo/shared/widgets/image_render.dart';
import 'package:khomo/shared/widgets/image_uploader.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class ImagePickerSection extends StatefulWidget {
  final int maxImages;
  final ValueChanged<List<File>> onImagesChanged;

  const ImagePickerSection({
    super.key,
    this.maxImages = 8,
    required this.onImagesChanged,
  });

  @override
  State<ImagePickerSection> createState() => _ImagePickerSectionState();
}

class _ImagePickerSectionState extends State<ImagePickerSection> {
  final ImagePicker picker = ImagePicker();
  final helper = FunctionHelpers();
  final customWidgets = MinorWidgets();
  
  List<File> _compressedImages = [];

  Future<void> _pickInitialImages() async {
    final images = await picker.pickMultiImage(
      imageQuality: 80,
      limit: widget.maxImages,
    );

    if (images.isNotEmpty) {
      if (images.length > widget.maxImages) {
        SnackbarService.showInfo("You can only select a maximum of ${widget.maxImages} images.");
      }
      if (images.length < 2) {
        SnackbarService.showInfo("Select at least 2 or more images");
        return;
      }

      final compressed = await helper.compressImages(images);

      setState(() {
        _compressedImages = compressed.take(widget.maxImages).toList();
      });
      widget.onImagesChanged(_compressedImages);
    }
  }

  Future<void> _onAddMore() async {
    int remainingLimit = widget.maxImages - _compressedImages.length;

    if (remainingLimit == 1) {
      final newImage = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (newImage == null) return;

      final newImageCompressed = await helper.compressImages([newImage]);

      setState(() {
        _compressedImages.addAll(newImageCompressed);
      });
      widget.onImagesChanged(_compressedImages);

    } else if (remainingLimit > 1) {
      final newImages = await picker.pickMultiImage(
        imageQuality: 80,
        limit: remainingLimit,
      );

      if (newImages.isNotEmpty) {
        final newCompressed = await helper.compressImages(newImages);
        setState(() {
          if (_compressedImages.length + newCompressed.length > widget.maxImages) {
            final allowed = widget.maxImages - _compressedImages.length;
            _compressedImages.addAll(newCompressed.take(allowed));
            SnackbarService.showInfo("You can only select a maximum of ${widget.maxImages} images.");
          } else {
            _compressedImages.addAll(newCompressed);
          }
        });
        widget.onImagesChanged(_compressedImages);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return customWidgets.buildCard(
      context,
      icon: Symbols.photo_library_rounded,
      title: "Photos",
      subtitle: "Add 2–${widget.maxImages} photos of your property",
      child: _compressedImages.isEmpty
          ? GestureDetector(
              onTap: _pickInitialImages,
              child: const ImageUploader(),
            )
          : Column(
              spacing: Appspacing.md,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${_compressedImages.length} images added"),
                ImageRender(
                  images: _compressedImages,
                  deletionFunc: (index) {
                    setState(() {
                      _compressedImages.removeAt(index);
                    });
                    widget.onImagesChanged(_compressedImages);
                  },
                  onAddMore: _onAddMore,
                ),
              ],
            ),
    );
  }
}
