import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RequestError extends StatelessWidget {
  const RequestError({super.key, required this.onRetry});
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('api_error'.tr()),
        const SizedBox(height: 12),
        FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
      ],
    ),
  );
}
