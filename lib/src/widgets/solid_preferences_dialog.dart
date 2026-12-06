/// Settings dialogue, a section for each group of preferences.
///
/// Copyright (C) 2025, Software Innovation Institute, ANU.
///
/// Licensed under the MIT License (the "License").
///
/// License: https://choosealicense.com/licenses/mit/.
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.
///
/// Authors: Tony Chen, Graham Williams

library;

import 'package:material_ui/material_ui.dart';

import 'package:solidui/src/widgets/solid_preferences_sections.dart';

/// A dialogue of user settings, one section for each group of them: the
/// AppBar button order, where the menu sits on a narrow screen, the size of
/// the desktop window, and whether the login page is shown at start-up.
///
/// A section appears only where it applies, so an app that has turned off the
/// menu preferences, one running on the web where there is no window to
/// size, or one that requires a login, simply shows fewer sections. Adding a section here adds it to every
/// solidui app.
///
/// The sections themselves are [SolidPreferencesSections], which
/// the Profile dialogue also shows below the profile. This dialogue remains
/// for an app with no profile menu, reached from its About dialogue.

class SolidPreferencesDialog extends StatefulWidget {
  /// Optional callback when preferences are saved.

  final VoidCallback? onSave;

  /// Optional title for the dialogue.

  final String title;

  /// Whether to offer the AppBar button order section.

  final bool showAppBarSection;

  /// Whether to offer the menu layout section.

  final bool showMenuSection;

  /// Scaffold default for the menu layout, used until the user has saved a
  /// preference of their own.

  final bool scaffoldMenuInBottomBar;

  const SolidPreferencesDialog({
    super.key,
    this.onSave,
    this.title = 'Settings',
    this.showAppBarSection = true,
    this.showMenuSection = true,
    this.scaffoldMenuInBottomBar = true,
  });

  /// Shows the settings dialogue.

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onSave,
    bool showAppBarSection = true,
    bool showMenuSection = true,
    bool scaffoldMenuInBottomBar = true,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => SolidPreferencesDialog(
        onSave: onSave,
        showAppBarSection: showAppBarSection,
        showMenuSection: showMenuSection,
        scaffoldMenuInBottomBar: scaffoldMenuInBottomBar,
      ),
    );
  }

  @override
  State<SolidPreferencesDialog> createState() => _SolidPreferencesDialogState();
}

class _SolidPreferencesDialogState extends State<SolidPreferencesDialog> {
  final GlobalKey<SolidPreferencesSectionsState> _sections =
      GlobalKey<SolidPreferencesSectionsState>();

  /// Save every section, and close — unless a section reports that what the
  /// user typed cannot be used, in which case it has marked the field and the
  /// dialogue stays open on it.

  Future<void> _savePreferences() async {
    final saved = await _sections.currentState?.save() ?? true;
    if (!saved) return;

    widget.onSave?.call();

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.tune),
          const SizedBox(width: 8),
          Flexible(child: Text(widget.title)),
        ],
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: SolidPreferencesSections(
            key: _sections,
            showAppBarSection: widget.showAppBarSection,
            showMenuSection: widget.showMenuSection,
            scaffoldMenuInBottomBar: widget.scaffoldMenuInBottomBar,
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      actions: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 8,
          runSpacing: 8,
          children: [
            TextButton(
              onPressed: () => _sections.currentState?.restoreDefault(),
              child: const Text('Default'),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _savePreferences,
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
