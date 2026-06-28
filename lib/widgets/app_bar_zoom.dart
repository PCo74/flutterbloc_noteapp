import 'package:flutter/material.dart';

class AppBarZoom extends StatelessWidget implements PreferredSizeWidget {
  const AppBarZoom({
    super.key,
    required this.title,
    required this.changeSizeFont,
  });

  final String title;
  final void Function(bool) changeSizeFont;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: ThemeData.light().primaryColorLight,
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.zoom_out),
          iconSize: 30.0,
          tooltip: 'Zoom out',
          onPressed: () {
            changeSizeFont(false);
          },
        ),
        IconButton(
          icon: const Icon(Icons.zoom_in),
          iconSize: 30.0,
          tooltip: 'Zoom in',
          onPressed: () {
            changeSizeFont(true);
          },
        ),   
      ],
    );
  }
}
