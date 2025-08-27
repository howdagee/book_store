import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:book_store/core/utils/locator.dart';
import 'package:book_store/core/utils/internal_notification/notify_service.dart';

enum HapticFeedbackEvent {
  lightImpact,
  mediumImpact,
  heavyImpact,
  selectionClick,
  success,
  error,
  warning,
}

class HapticFeedbackListener extends StatefulWidget {
  const HapticFeedbackListener({required this.child, super.key});
  final Widget child;

  @override
  State<HapticFeedbackListener> createState() => _HapticFeedbackListenerState();
}

class _HapticFeedbackListenerState extends State<HapticFeedbackListener> {
  late final NotifyService _notifyService = locator<NotifyService>();

  @override
  void initState() {
    super.initState();
    _notifyService.hapticFeedbackEvent.addListener(
      _onHapticFeedbackEventChanged,
    );
  }

  @override
  void dispose() {
    _notifyService.hapticFeedbackEvent.removeListener(
      _onHapticFeedbackEventChanged,
    );
    super.dispose();
  }

  void _onHapticFeedbackEventChanged() {
    final event = _notifyService.hapticFeedbackEvent.value;
    if (event == null) return;

    switch (event) {
      case HapticFeedbackEvent.lightImpact:
        HapticFeedback.lightImpact();
      case HapticFeedbackEvent.mediumImpact:
        HapticFeedback.mediumImpact();
      case HapticFeedbackEvent.heavyImpact:
        HapticFeedback.heavyImpact();
      case HapticFeedbackEvent.selectionClick:
        HapticFeedback.selectionClick();
      case HapticFeedbackEvent.success:
        // Consider a specific pattern or fallback to light/medium impact
        HapticFeedback.mediumImpact(); // Example, adjust as needed
      case HapticFeedbackEvent.error:
        // Consider a specific pattern or fallback to heavy impact
        HapticFeedback.heavyImpact(); // Example, adjust as needed
      case HapticFeedbackEvent.warning:
        // Consider a specific pattern or fallback to light impact
        HapticFeedback.lightImpact(); // Example, adjust as needed
    }
    // Clear the event after handling
    _notifyService.clearHapticFeedbackEvent();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
