/// Whether this app has ever been used with a Pod on this device.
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

import 'package:flutter/foundation.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:solidpod/solidpod.dart' show AppInfo;

/// Whether this app has ever been logged in to a Pod on this device.
///
/// 20261224 gjw Decides how `SolidLogin` starts when the app leaves
/// `skipLogin` unset. Never logged in, the app goes straight in without a
/// Pod. Logged in before, a saved session that can be restored still goes
/// straight in, and one that cannot stops at the login page, rather than
/// quietly carrying on without the Pod the user has been using.
///
/// solidpod's stored WebID cannot be the record: logging out deletes it, so
/// a deliberate logout would look like a device that had never seen a Pod.
/// The record is kept apart, as a device preference, and is never cleared.
///
/// It is noted whenever solidui finds a live login: by the login status
/// notifier, which every login path and `SolidScaffold` refresh, and when a
/// session is carried into the app at start-up.
///
/// Each app keeps its own record, under `<app>.podLoginSeen`, where `<app>`
/// is the `SolidLogin.appDirectory` or, when that is empty, the app's
/// canonical name, as solidpod also uses for the app's folder on the Pod.
/// Apps that kept their own record before solidui did used the same key, so
/// their users' records carry over.

class SolidPodLoginRecord {
  SolidPodLoginRecord._();

  static String _app = '';

  /// Name the app the record belongs to. Called by `SolidLogin` with its
  /// `appDirectory`. Empty leaves the app's canonical name to be used.

  static void useApp(String appDirectory) {
    if (appDirectory.trim().isNotEmpty) _app = appDirectory.trim();
  }

  /// The SharedPreferences key the record is kept under.

  static Future<String> key() async {
    var app = _app;
    if (app.isEmpty) {
      try {
        app = await AppInfo.canonicalName;
      } on Object catch (e) {
        debugPrint('[SolidPodLoginRecord] no app name, using solidui: $e');
      }
    }
    if (app.isEmpty) app = 'solidui';

    return '$app.podLoginSeen';
  }

  /// Whether a Pod login has been recorded for this app. A record that
  /// cannot be read answers false, which starts the app rather than stopping
  /// at a login page.

  static Future<bool> seen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(await key()) ?? false;
    } on Object catch (e) {
      debugPrint('[SolidPodLoginRecord] could not read the record: $e');
      return false;
    }
  }

  /// Record that this app has been logged in to a Pod.

  static Future<void> note() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final k = await key();
      if (prefs.getBool(k) != true) await prefs.setBool(k, true);
    } on Object catch (e) {
      debugPrint('[SolidPodLoginRecord] could not save the record: $e');
    }
  }

  /// Whether the app starts straight in by default, as `SolidLogin` decides
  /// it from its `skipLogin` and `podOptional`.
  ///
  /// [skipLogin] given is the app's own choice. Unset, an app that can be
  /// used without a Pod starts straight in until it has been used with one,
  /// and an app that needs a Pod never does.

  static Future<bool> skipByDefault({
    required bool? skipLogin,
    required bool podOptional,
  }) async => skipLogin ?? (podOptional && !await seen());

  /// Forget the app name, so a test can start afresh.

  @visibleForTesting
  static void reset() => _app = '';
}
