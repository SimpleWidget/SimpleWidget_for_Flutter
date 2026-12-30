import 'package:flutter/material.dart';

import '../../theme/tokens.dart';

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
        return SimpleWidgetTokens.primary;
      case SButtonType.success:
        return SimpleWidgetTokens.success;
      case SButtonType.warning:
        return SimpleWidgetTokens.warning;
      case SButtonType.danger:
        return SimpleWidgetTokens.danger;
      case SButtonType.info:
        return SimpleWidgetTokens.info;
      case SButtonType.text:
        return Colors.transparent;
      case SButtonType.defaultColor:
        return SimpleWidgetTokens.defaultColor;
    }
  }

  Color _getTextColor() {
    switch (type) {
      case SButtonType.primary:
      case SButtonType.success:
      case SButtonType.danger:
      case SButtonType.info:
        return SimpleWidgetTokens.textPrimary;
      case SButtonType.warning:
      case SButtonType.text:
      case SButtonType.defaultColor:
        return SimpleWidgetTokens.textDefault;
    }
  }

  double _getHeight() {
    return SimpleWidgetTokens.getSizeByName(_sizeName);
  }

  double _getFontSize() {
    return SimpleWidgetTokens.getFontSizeByName(_sizeName);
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

  String get _sizeName {
    switch (size) {
      case SButtonSize.large:
        return 'large';
      case SButtonSize.middle:
        return 'middle';
      case SButtonSize.small:
        return 'small';
      case SButtonSize.mini:
        return 'mini';
    }
  }

  @override
  Widget build(BuildContext context) {
    final background = _getBackgroundColor();
    final foreground = _getTextColor();

    return GestureDetector(
      onTap: disabled ? null : onPressed,
      child: Container(
        height: _getHeight(),
        padding: EdgeInsets.symmetric(horizontal: _getPadding()),
        decoration: BoxDecoration(
          color: disabled ? background.withOpacity(0.5) : background,
          borderRadius: BorderRadius.circular(SimpleWidgetTokens.borderRadius),
        ),
        // The child is usually a Text, but it can be any widget, so the colour
        // and the font size are applied through the ambient text style rather
        // than by rebuilding the child.
        child: DefaultTextStyle.merge(
          style: TextStyle(
            color: foreground,
            fontSize: _getFontSize(),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}
