import 'package:flutter/material.dart';

class TodoAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showLeading;
  final bool showActions;
  final String pageTitle;

  const TodoAppBar({
    super.key,
    required this.showLeading,
    required this.showActions,
    required this.pageTitle,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: showLeading
          ? IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios),
            )
          : null,
      title: Text(
        pageTitle,
        style: TextStyle(
          color: Colors.deepPurple,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: showActions
          ? [
              IconButton(
                onPressed: () {
                  // Добавьте логику для смены темы
                },
                icon: const Icon(Icons.sunny),
              ),
            ]
          : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
    );
  }
}
