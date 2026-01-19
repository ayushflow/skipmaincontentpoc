import 'package:flutter/material.dart';

class MainContentFocusTarget extends StatelessWidget {
  const MainContentFocusTarget({
    super.key,
    required this.focusNode,
    required this.child,
  });

  final FocusNode focusNode;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Main content',
      child: Focus(
        focusNode: focusNode,
        child: child,
      ),
    );
  }
}
