import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SkipToMainContentLink extends StatefulWidget {
  const SkipToMainContentLink({
    super.key,
    required this.targetFocusNode,
    this.label = 'Skip to main content',
  });

  final FocusNode targetFocusNode;
  final String label;

  @override
  State<SkipToMainContentLink> createState() => _SkipToMainContentLinkState();
}

class _SkipToMainContentLinkState extends State<SkipToMainContentLink> {
  bool _isFocused = false;

  void _handleActivation() {
    widget.targetFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      label: widget.label,
      child: Focus(
        onFocusChange: (focused) {
          setState(() => _isFocused = focused);
        },
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent &&
              (event.logicalKey == LogicalKeyboardKey.enter ||
                  event.logicalKey == LogicalKeyboardKey.space)) {
            _handleActivation();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: _handleActivation,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            transform: Matrix4.translationValues(0, _isFocused ? 0 : -60, 0),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: _isFocused ? 1.0 : 0.0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(4),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: Text(
                  widget.label,
                  style: TextStyle(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
