import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'Akademik Planlayıcı',
        style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.4),
      ),
      centerTitle: true,
    );
  }
}
