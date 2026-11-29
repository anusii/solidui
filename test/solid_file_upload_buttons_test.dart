/// Tests for the icon-only buttons of the file upload row.
///
/// Copyright (C) 2026, Software Innovation Institute, ANU.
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
/// Authors: Graham Williams

library;

import 'package:material_ui/material_ui.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:markdown_tooltip/markdown_tooltip.dart';

import 'package:solidui/src/widgets/solid_file_upload_buttons.dart';
import 'package:solidui/src/widgets/solid_file_upload_config.dart';

Future<void> _pump(WidgetTester tester, Widget Function(BuildContext) build) =>
    tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: Builder(builder: build)),
      ),
    );

String _tooltip(WidgetTester tester) =>
    tester.widget<MarkdownTooltip>(find.byType(MarkdownTooltip)).message;

void main() {
  testWidgets('upload is an icon with no label, explained by its tooltip', (
    tester,
  ) async {
    var pressed = 0;
    await _pump(
      tester,
      (context) => SolidFileUploadButtons.buildUploadButton(
        context: context,
        config: const SolidFileUploadConfig(),
        state: const SolidFileUploadState(),
        onPressed: () => pressed++,
      ),
    );

    expect(find.byIcon(Icons.file_upload), findsOneWidget);
    expect(find.text('Upload File'), findsNothing);
    expect(_tooltip(tester), contains('**Upload File**'));

    await tester.tap(find.byIcon(Icons.file_upload));
    expect(pressed, 1);
  });

  testWidgets('an app tooltip for upload is used as given', (tester) async {
    await _pump(
      tester,
      (context) => SolidFileUploadButtons.buildUploadButton(
        context: context,
        config: const SolidFileUploadConfig(uploadTooltip: '**Mine**'),
        state: const SolidFileUploadState(),
        onPressed: () {},
      ),
    );

    expect(_tooltip(tester), '**Mine**');
  });

  testWidgets('an upload in progress shows a spinner and is disabled', (
    tester,
  ) async {
    await _pump(
      tester,
      (context) => SolidFileUploadButtons.buildUploadButton(
        context: context,
        config: const SolidFileUploadConfig(),
        state: const SolidFileUploadState(uploadInProgress: true),
        onPressed: () {},
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(
      tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed,
      isNull,
    );
  });

  testWidgets('the profile buttons now have tooltips', (tester) async {
    await _pump(
      tester,
      (context) => SolidFileUploadButtons.buildProfileImportButton(
        context: context,
        state: const SolidFileUploadState(),
        onPressed: () {},
      ),
    );

    expect(find.text('Import Profile'), findsNothing);
    expect(_tooltip(tester), contains('**Import Profile**'));
  });
}
