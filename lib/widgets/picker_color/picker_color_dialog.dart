import 'package:flutter/material.dart';
import 'package:flutter_material_color_picker/flutter_material_color_picker.dart';
import 'package:flutterbloc_noteapp/build_context_ext.dart';

Future<int?> pickColor(BuildContext context, int currentColor) async {
    //final String title = context.l10n.pick_color;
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
          title: Text(context.l10n.pick_color),
          content: content,
          actions: [
            TextButton(
              onPressed: Navigator.of(context).pop,
              child: Text(context.l10n.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(selectedColor);
              },
              child: Text(context.l10n.ok),
            ),
          ],
        );
      },
    );
    return result;
    
  }
