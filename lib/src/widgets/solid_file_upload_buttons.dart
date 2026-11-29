/// Button builder widgets for the file upload area.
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
/// Authors: Tony Chen

library;

import 'package:material_ui/material_ui.dart';

import 'package:markdown_tooltip/markdown_tooltip.dart';

import 'solid_file_upload_config.dart';

/// A collection of button builders for file upload operations.

class SolidFileUploadButtons {
  const SolidFileUploadButtons._();

  /// Builds an icon-only button for the main row, explained by [tooltip].
  ///
  /// 20261130 gjw The main row is icons only. Five labelled buttons sharing
  /// one row were squeezed until their text was cut off; the tooltip, which
  /// a MarkdownTooltip shows on a disabled button too, now says what each
  /// one does.

  static Widget _buildIconButton({
    required IconData icon,
    required String tooltip,
    required bool busy,
    required VoidCallback? onPressed,
    required Color background,
    required Color foreground,
    bool showsProgress = false,
  }) {
    return MarkdownTooltip(
      message: tooltip,
      child: ElevatedButton(
        onPressed: busy ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: background,
          foregroundColor: foreground,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: busy && showsProgress
            ? const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(icon),
      ),
    );
  }

  /// Builds the main upload button.
  ///
  /// [SolidFileUploadConfig.uploadTooltip] explains it when given, and
  /// otherwise a tooltip headed by [SolidFileUploadConfig.uploadButtonText].

  static Widget buildUploadButton({
    required BuildContext context,
    required SolidFileUploadConfig config,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
  }) {
    final colours = Theme.of(context).colorScheme;

    return _buildIconButton(
      icon: Icons.file_upload,
      tooltip:
          config.uploadTooltip ??
          '''

**${config.uploadButtonText}**

Choose a file on this device to upload to the current folder of your Pod.

''',
      busy: state.uploadInProgress,
      onPressed: onPressed,
      background: colours.primaryContainer,
      foreground: colours.onPrimaryContainer,
      showsProgress: true,
    );
  }

  /// Builds the CSV import button.

  static Widget buildCsvImportButton({
    required BuildContext context,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
  }) {
    final colours = Theme.of(context).colorScheme;

    return _buildIconButton(
      icon: Icons.table_chart,
      tooltip: '''

**Import CSV**

Choose a CSV file on this device and add its rows to your records in this
folder of your Pod. The file must follow the folder's CSV format.

''',
      busy: state.importInProgress,
      onPressed: onPressed,
      background: colours.secondaryContainer,
      foreground: colours.onSecondaryContainer,
    );
  }

  /// Builds the CSV export button.

  static Widget buildCsvExportButton({
    required BuildContext context,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
  }) {
    final colours = Theme.of(context).colorScheme;

    return _buildIconButton(
      icon: Icons.download,
      tooltip: '''

**Export CSV**

Save the records in this folder of your Pod to a CSV file on this device,
for a backup or to analyse them elsewhere.

''',
      busy: state.exportInProgress,
      onPressed: onPressed,
      background: colours.tertiaryContainer,
      foreground: colours.onTertiaryContainer,
    );
  }

  /// Builds the profile import button.

  static Widget buildProfileImportButton({
    required BuildContext context,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
  }) {
    final colours = Theme.of(context).colorScheme;

    return _buildIconButton(
      icon: Icons.person,
      tooltip: '''

**Import Profile**

Choose a profile file on this device and save it as your profile in your
Pod, replacing the one there.

''',
      busy: state.importInProgress,
      onPressed: onPressed,
      background: colours.secondaryContainer,
      foreground: colours.onSecondaryContainer,
    );
  }

  /// Builds the profile export button.

  static Widget buildProfileExportButton({
    required BuildContext context,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
  }) {
    final colours = Theme.of(context).colorScheme;

    return _buildIconButton(
      icon: Icons.download,
      tooltip: '''

**Export Profile**

Save your profile from your Pod to a file on this device.

''',
      busy: state.exportInProgress,
      onPressed: onPressed,
      background: colours.tertiaryContainer,
      foreground: colours.onTertiaryContainer,
    );
  }

  /// Builds a generic text button with tooltip.

  static Widget buildTextButton({
    required BuildContext context,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required String tooltip,
  }) {
    final textButton = TextButton.icon(
      onPressed: state.uploadInProgress ? null : onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        minimumSize: const Size(160, 40),
      ),
    );

    return MarkdownTooltip(message: tooltip, child: textButton);
  }

  /// Builds a full-width button with accent background.

  static Widget buildFullWidthButton({
    required BuildContext context,
    required SolidFileUploadState state,
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required String tooltip,
  }) {
    final textButton = TextButton.icon(
      onPressed: state.uploadInProgress ? null : onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: Theme.of(context).colorScheme.primary
            .withValues(alpha: 0.1),
      ),
    );

    return SizedBox(
      width: double.infinity,
      child: MarkdownTooltip(message: tooltip, child: textButton),
    );
  }
}
