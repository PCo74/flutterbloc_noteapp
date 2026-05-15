import 'package:flutter/material.dart';
import 'package:flutter_material_color_picker/flutter_material_color_picker.dart';

Future<int?> pickColor(BuildContext context, int currentColor) async {
    const String title = "Full Material Color picker";
    int? selectedColor = currentColor;
    //int? _tempMainColor;
    final Widget content = MaterialColorPicker(
      selectedColor: Color(currentColor),
      //onMainColorChange: (color) => _tempMainColor = color?.toARGB32(),
      onColorChange: (color) => selectedColor = color.toARGB32(),
    );
    final int? result = await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          contentPadding: const EdgeInsets.all(18.0),
          title: const Text(title),
          content: content,
          actions: [
            TextButton(
              onPressed: Navigator.of(context).pop,
              child: const Text('CANCEL'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(selectedColor);
              },
              child: const Text('SUBMIT'),
            ),
          ],
        );
      },
    );
    return result;
    
  }
