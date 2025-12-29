import 'package:flutter/material.dart';
import 'package:parity_cube_project/common_Utils/common_widget.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onSearchTap;

  const CommonAppBar({super.key, required this.title, this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue,
      title: Text(
        title,
        style: CommonWidget.appTextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
      ),
      centerTitle: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.search,size: 25,color: Colors.black,),
          onPressed:
              onSearchTap ??
              () {
                debugPrint("Search clicked");
              },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
