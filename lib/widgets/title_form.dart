import 'package:flutter/material.dart';

class TitleForm extends StatelessWidget {
  const TitleForm({super.key, required this.text, required this.isNew});

  final String text;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    //Icons.edit;
    IconData iconData = isNew ? Icons.add_circle_outline : Icons.edit_note;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(text),
        const SizedBox(width: 8),
        CircleAvatar(
          child: IconButton(
            icon: Icon(iconData, color: Colors.green), onPressed: null,),
        ),
      ],
    );
  }
}