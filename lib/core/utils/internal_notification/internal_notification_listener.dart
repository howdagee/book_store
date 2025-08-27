import 'package:flutter/material.dart';
import 'package:book_store/core/utils/internal_notification/haptic_feedback/haptic_feedback_listener.dart';
import 'package:book_store/features/common/toast/toast_view.dart';

class InternalNotificationListener extends StatelessWidget {
  const InternalNotificationListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return HapticFeedbackListener(child: ToastView(child: child));
  }
}
