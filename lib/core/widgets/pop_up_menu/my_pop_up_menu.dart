import 'package:flutter/material.dart';
import 'package:lingo_keep/common_ui/resources/my_text_style.dart';
import 'package:lingo_keep/core/widgets/pop_up_menu/enums/pop_up_enum.dart';

class MyPopUpMenu extends StatelessWidget {
  const MyPopUpMenu({
    super.key,
    this.onSelected,
    this.iconColor,
    this.backgroundColor,
  });

  final void Function(PopUpEnum popupEnum)? onSelected;
  final Color? iconColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<PopUpEnum>(
      onSelected: onSelected,
      padding: EdgeInsets.zero,
      icon: Icon(Icons.more_vert_rounded, color: iconColor),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: backgroundColor,
      elevation: 4,
      menuPadding: const EdgeInsets.all(0),
      itemBuilder: (context) =>
          PopUpEnum.values.map((e) => _popupItem(popupEnum: e)).toList(),
    );
  }

  PopupMenuItem<PopUpEnum> _popupItem({required PopUpEnum popupEnum}) {
    return PopupMenuItem(
      value: popupEnum,
      child: Row(
        spacing: 8,
        children: [
          Icon(
            PopUpEnum.icon[popupEnum],
            size: 20,
            color: PopUpEnum.color[popupEnum],
          ),
          Text(
            PopUpEnum.tr[popupEnum] ?? '',
            style: MyTextStyle.medium.copyWith(
              fontSize: 14,
              color: PopUpEnum.color[popupEnum],
            ),
          ),
        ],
      ),
    );
  }
}
