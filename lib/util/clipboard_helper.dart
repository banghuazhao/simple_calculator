import 'dart:async';

import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/processor.dart';
import 'package:simple_calculator/util/input_feedback.dart';
import 'package:simple_calculator/util/input_settings.dart';

/// Tells what was just copied.
class CopyReport extends ChangeNotifier {
  Object? source;

  void _add(Object source) {
    this.source = source;
    notifyListeners();
  }
}

class ClipboardHelper {
  /// How long a message stays, and the check mark of what was copied.
  static const messageDuration = Duration(milliseconds: 1200);

  static final copied = CopyReport();

  /// Whether the system itself shows what was copied, as Android does since
  /// version 13. That would cover a message from here.
  @visibleForTesting
  static bool shownBySystem = false;

  static Future<void> init() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    const channel = MethodChannel('com.appsbay.simple_calculator/clipboard');
    shownBySystem = await channel.invokeMethod<bool>('shownBySystem') ?? false;
  }

  /// What [copyNumber] puts on the clipboard.
  static String numberText(String number) =>
      InputSettings.instance.localizeNumber(number);

  /// Copies a stored number with the user's decimal separator, ungrouped so it
  /// can be pasted into other apps.
  static Future<void> copyNumber(BuildContext context, String number) async {
    if (number == 'Error') return;
    await copy(context, numberText(number));
  }

  /// The [CopyIcon] of the [source], by default the text itself, confirms it.
  static Future<void> copy(
    BuildContext context,
    String text, {
    String? confirmation,
    Object? source,
  }) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } catch (error) {
      debugPrint('Clipboard unavailable: $error');
      return;
    }
    if (!context.mounted) return;
    copied._add(source ?? text);
    // Feedback is optional; it must not delay successful copy confirmation.
    unawaited(InputFeedback.mediumImpact());
    if (confirmation != null || !shownBySystem) {
      showMessage(context, confirmation ?? S.of(context).copied);
    }
  }

  /// Reads the clipboard and enters it as the current number when it is a
  /// single valid number. Always tells the user what happened.
  static Future<void> paste(BuildContext context) async {
    String? text;
    try {
      text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    } catch (error) {
      debugPrint('Clipboard unavailable: $error');
      if (context.mounted) {
        showMessage(context, S.of(context).clipboardUnavailable);
      }
      return;
    }
    if (!context.mounted) return;
    final strings = S.of(context);
    if (text != null && Processor.paste(text)) {
      unawaited(InputFeedback.lightImpact());
      showMessage(context, strings.pasted);
    } else {
      showMessage(context, strings.invalidPaste);
    }
  }

  static void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          duration: messageDuration,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 4,
        ),
      );
  }
}
