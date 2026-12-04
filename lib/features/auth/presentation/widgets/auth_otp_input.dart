import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthOtpInput extends StatelessWidget {
  const AuthOtpInput({
    required this.controller,
    required this.focusNode,
    required this.value,
    required this.hasError,
    required this.enabled,
    required this.onChanged,
    this.length = 6,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String value;
  final bool hasError;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final int length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = hasError
        ? theme.colorScheme.error
        : theme.colorScheme.outline;

    return GestureDetector(
      onTap: enabled ? focusNode.requestFocus : null,
      child: SizedBox(
        height: 64,
        child: Stack(
          children: [
            Row(
              children: List.generate(length, (index) {
                final digit = index < value.length ? value[index] : '';

                final isActive = index == value.length && enabled;

                return Expanded(
                  child: Container(
                    height: 60,
                    margin: EdgeInsets.only(right: index == length - 1 ? 0 : 8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border.all(
                        color: hasError
                            ? theme.colorScheme.error
                            : isActive
                            ? theme.colorScheme.primary
                            : borderColor,
                        width: 1.4,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      digit,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                );
              }),
            ),

            // Invisible text field handles keyboard input and paste.
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  enabled: enabled,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  maxLength: length,
                  showCursor: false,
                  style: const TextStyle(
                    color: Colors.transparent,
                    fontSize: 1,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(length),
                  ],
                  decoration: const InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: onChanged,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
