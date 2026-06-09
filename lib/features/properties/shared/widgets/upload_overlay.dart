import 'package:flutter/material.dart';
import 'package:khomo/core/themes/appspacing.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class UploadOverlay extends StatelessWidget {
  final ValueNotifier<String> statusNotifier;

  const UploadOverlay({super.key,required this.statusNotifier});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12)
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
              ValueListenableBuilder<String>(
                valueListenable: statusNotifier,
                builder:(context, value, child) {
                return value == "Success" ?
                Icon(Symbols.check_circle_rounded,size: 48,color: Colors.green,)
                :
                SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                  ),
                );
                },
              ),

            SizedBox(width: Appspacing.lg),

            Flexible(
              child: ValueListenableBuilder<String>(
                valueListenable: statusNotifier,
                builder:(_, status, _) => Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    status,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    statusNotifier.value == "Success" ?
                    "Listing created successfully."
                    :
                    'This should only take a moment.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.hintColor,
                    ),
                  ),
                ],
              ),)
            ),
          ],
        ),
      ),
    );
  }
}