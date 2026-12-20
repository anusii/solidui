/// A default app bar.
///
// Time-stamp: <Sunday 2024-07-11 12:55:00 +1000 Anushka Vidange>
///
/// Copyright (C) 2024-2025, Software Innovation Institute, ANU.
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
/// Authors: Anushka Vidanage, Ashley Tang

library;

import 'package:material_ui/material_ui.dart';

import 'package:solidui/src/widgets/solid_login_helper.dart'
    show pushReplacement;

/// A default app bar that is used when user does not define an app bar for
/// the UI
PreferredSizeWidget defaultAppBar(
  BuildContext context,
  String title,
  Color backgroundColor,
  Widget child, {
  VoidCallback? onNavigateBack,
  bool Function()? getResult,
}) {
  return AppBar(
    leading: IconButton(
      icon: Icon(
        Icons.arrow_back,
        color:
            ThemeData.estimateBrightnessForColor(backgroundColor) ==
                Brightness.dark
            ? Colors.white
            : Colors.black87,
      ),
      onPressed: () {
        // Call the callback if provided.

        onNavigateBack?.call();

        if (getResult != null) {
          // Pop with result from callback.

          Navigator.pop(context, getResult());
        } else if (Navigator.canPop(context)) {
          // 20261221 gjw Back to the page this one was pushed from.
          // pushReplacement clears the whole stack, leaving [child] as the
          // only route, so an app that pushed this page and gave it a child
          // that pops (rolopod's "Return" page) then popped its last route
          // to a black screen with nothing to tap.

          Navigator.pop(context);
        } else {
          // Nothing to go back to: use the original pushReplacement
          // behaviour, showing [child] in its place.

          pushReplacement(context, child);
        }
      },
    ),
    backgroundColor: backgroundColor,
    elevation: 0,
    scrolledUnderElevation: 0.5,
    title: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        fontSize: 18,
      ),
    ),
  );
}
