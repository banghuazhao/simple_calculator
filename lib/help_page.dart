import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator/generated/l10n.dart';
import 'package:simple_calculator/util/app_motion.dart';
import 'package:simple_calculator/util/theme_model.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ThemeModel>(context);
    final strings = S.of(context);
    final bodyStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      color: model.readableTextColor,
      height: 1.5,
    );
    final headingStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
      color: model.readableTextColor,
      fontWeight: FontWeight.w600,
    );
    final keyStyle = bodyStyle?.copyWith(fontWeight: FontWeight.w600);

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Semantics(
        header: true,
        child: Text(text, style: headingStyle),
      ),
    );

    Widget paragraph(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(text, style: bodyStyle),
    );

    Widget shortcut(String keys, String description) => Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(keys, style: keyStyle),
          const SizedBox(height: 4),
          Text(description, style: bodyStyle),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: model.backgroundColor,
      appBar: AppBar(
        backgroundColor: model.backgroundColor,
        elevation: 0,
        leading: BackButton(color: model.readableTextColor),
        title: Text(
          strings.helpAndShortcuts,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: model.readableTextColor),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StaggeredEntrance(
                      index: 0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          heading(strings.helpBasics),
                          paragraph(strings.helpCopy),
                          paragraph(strings.helpCopyHistory),
                          paragraph(strings.helpUndo),
                          paragraph(strings.helpHistory),
                          paragraph(strings.helpPaste),
                          paragraph(strings.helpPercent),
                          paragraph(strings.helpEditOperands),
                          paragraph(strings.helpEverydayTools),
                          paragraph(strings.helpConverter),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    StaggeredEntrance(
                      index: 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          heading(strings.helpKeyboard),
                          shortcut('0–9', strings.shortcutNumbers),
                          shortcut(
                            '+  -  *  /  %  .  ,',
                            strings.shortcutOperators,
                          ),
                          shortcut('F9', strings.changeSign),
                          shortcut('Enter / =', strings.shortcutEquals),
                          shortcut('Backspace', strings.shortcutBackspace),
                          shortcut('Escape', strings.shortcutClear),
                          shortcut('Ctrl / Cmd + Z', strings.shortcutUndo),
                          shortcut(
                            'Ctrl / Cmd + Shift + Z',
                            strings.shortcutRedo,
                          ),
                          shortcut('Ctrl / Cmd + C', strings.copyResult),
                          shortcut('Ctrl / Cmd + V', strings.shortcutPaste),
                          shortcut('Ctrl / Cmd + H', strings.shortcutHistory),
                          shortcut('Ctrl / Cmd + K', strings.shortcutTools),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    StaggeredEntrance(
                      index: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          heading(strings.premium),
                          paragraph(strings.helpPremiumShortcut),
                          paragraph(strings.helpPremiumScientific),
                          paragraph(strings.helpPremiumFormulas),
                          paragraph(strings.helpScientificAdvanced),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
