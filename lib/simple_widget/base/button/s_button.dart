import 'package:flutter/material.dart';

enum SButtonType {
  primary,
  success,
  warning,
  danger,
  info,
  text,
  defaultColor,
}

enum SButtonSize {
  large,
  middle,
  small,
  mini,
}

class SButton extends StatelessWidget {
  final SButtonType type;
  final SButtonSize size;
  final bool disabled;
  final VoidCallback? onPressed;
  final Widget child;

  const SButton({
    super.key,
    this.type = SButtonType.defaultColor,
    this.size = SButtonSize.middle,
    this.disabled = false,
    this.onPressed,
    required this.child,
  });

  Color _getBackgroundColor() {
    switch (type) {
      case SButtonType.primary:
        return const Color(0xFF2D5AF1);
      case SButtonType.success:
        return const Color(0xFF52B35E);
      case SButtonType.warning:
        return const Color(0xFFFCC202);
      case SButtonType.danger:
        return const Color(0xFFFF0200);
      case SButtonType.info:
        return const Color(0xFF909399);
      case SButtonType.text:
        return Colors.transparent;
      case SButtonType.defaultColor:
        return const Color(0xFFF0F0F0);
    }
  }

  Color _getTextColor() {
    switch (type) {
      case SButtonType.primary:
      case SButtonType.success:
      case SButtonType.danger:
      case SButtonType.info:
        return Colors.white;
      case SButtonType.warning:
        return const Color(0xFF333333);
      case SButtonType.text:
        return const Color(0xFF333333);
      case SButtonType.defaultColor:
        return const Color(0xFF333333);
    }
  }

  double _getHeight() {
    switch (size) {
      case SButtonSize.large:
        return 40.0;
      case SButtonSize.middle:
        return 35.0;
      case SButtonSize.small:
        return 30.0;
      case SButtonSize.mini:
        return 25.0;
    }
  }

  double _getFontSize() {
    switch (size) {
      case SButtonSize.large:
        return 15.0;
      case SButtonSize.middle:
        return 14.0;
      case SButtonSize.small:
        return 13.0;
      case SButtonSize.mini:
        return 12.0;
    }
  }

  double _getPadding() {
    switch (size) {
      case SButtonSize.large:
        return 30.0;
      case SButtonSize.middle:
        return 25.0;
      case SButtonSize.small:
        return 20.0;
      case SButtonSize.mini:
        return 15.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: disabled ? null : onPressed,
      child: Container(
        height: _getHeight(),
        padding: EdgeInsets.symmetric(horizontal: _getPadding()),
        decoration: BoxDecoration(
          color: disabled ? _getBackgroundColor().withOpacity(0.5) : _getBackgroundColor(),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Center(child: child),
      ),
    );
  }
}