/// Solid Scaffold Controller for managing subpage navigation.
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

/// Controller for managing SolidScaffold subpage navigation.
///
/// Provides a simple API for navigating to subpages without requiring
/// the user to manage state manually.
///
/// Example:
/// ```dart
/// final controller = SolidScaffoldController();
///
/// SolidScaffold(
///   controller: controller,
///   appBar: SolidAppBarConfig(
///     actions: [
///       SolidAppBarAction(
///         icon: Icons.settings,
///         onPressed: () => controller.navigateToSubpage(SettingsPage()),
///       ),
///     ],
///   ),
/// )
/// ```

class SolidScaffoldController extends ChangeNotifier {
  Widget? _currentSubpage;
  int _navigationVersion = 0;

  /// Get the current subpage being displayed.
  ///
  /// The subpage is wrapped with a unique key to ensure it is rebuilt
  /// each time [navigateToSubpage] is called, even for the same page type.

  Widget? get currentSubpage {
    if (_currentSubpage == null) return null;

    // Wrap with KeyedSubtree using the navigation version to force rebuild.

    return KeyedSubtree(
      key: ValueKey<int>(_navigationVersion),
      child: _currentSubpage!,
    );
  }

  /// Get the raw subpage widget without KeyedSubtree wrapper.
  /// Used internally by SolidScaffold for type matching.

  Widget? get rawSubpage => _currentSubpage;

  /// Navigate to a subpage.
  ///
  /// The subpage will be displayed using bodyOverride, taking precedence
  /// over menu-based navigation.
  ///
  /// Each call to this method will force a complete rebuild of the subpage,
  /// even when navigating to the same page type.
  ///
  /// The Navigation Rail will automatically highlight the corresponding menu
  /// item if the subpage's type matches any menu item's child widget type.

  void navigateToSubpage(Widget subpage) {
    _navigationVersion++;
    _currentSubpage = subpage;
    notifyListeners();
  }

  /// Clear the current subpage and return to menu navigation.

  void clearSubpage() {
    _currentSubpage = null;
    notifyListeners();
  }

  /// Check if a subpage is currently displayed.

  bool get hasSubpage => _currentSubpage != null;

  @override
  void dispose() {
    _currentSubpage = null;
    super.dispose();
  }
}
