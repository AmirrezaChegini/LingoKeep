import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

class BottomNavEntity extends Equatable {
  final String? title;
  final IconData? icon;
  final IconData? activeIcon;
  final VoidCallback? onTap;

  const BottomNavEntity({this.title, this.icon, this.activeIcon, this.onTap});

  @override
  List<Object?> get props => [title, icon, activeIcon, onTap];
}
