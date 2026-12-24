/// Tests for the record of a Pod login that decides the start-up.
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

import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:solidui/src/utils/solid_pod_login_record.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SolidPodLoginRecord.reset();
  });

  group('SolidPodLoginRecord', () {
    test('is not seen on a device never logged in', () async {
      SolidPodLoginRecord.useApp('rolopod');
      expect(await SolidPodLoginRecord.seen(), isFalse);
    });

    test('is seen once noted, and stays seen', () async {
      SolidPodLoginRecord.useApp('rolopod');
      await SolidPodLoginRecord.note();
      await SolidPodLoginRecord.note();
      expect(await SolidPodLoginRecord.seen(), isTrue);
    });

    test(
      'is kept under the app directory, so app records carry over',
      () async {
        SharedPreferences.setMockInitialValues({'rolopod.podLoginSeen': true});
        SolidPodLoginRecord.useApp('rolopod');
        expect(await SolidPodLoginRecord.key(), 'rolopod.podLoginSeen');
        expect(await SolidPodLoginRecord.seen(), isTrue);
      },
    );

    test('belongs to one app only', () async {
      SharedPreferences.setMockInitialValues({'photopod.podLoginSeen': true});
      SolidPodLoginRecord.useApp('rolopod');
      expect(await SolidPodLoginRecord.seen(), isFalse);
    });

    test('uses the canonical app name with no app directory', () async {
      PackageInfo.setMockInitialValues(
        appName: 'RoloPod',
        packageName: 'com.togaware.rolopod',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      SolidPodLoginRecord.useApp('');
      expect(await SolidPodLoginRecord.key(), 'rolopod.podLoginSeen');
    });
  });

  group('SolidPodLoginRecord.skipByDefault', () {
    setUp(() => SolidPodLoginRecord.useApp('rolopod'));

    Future<bool> skip({bool? skipLogin, bool podOptional = true}) =>
        SolidPodLoginRecord.skipByDefault(
          skipLogin: skipLogin,
          podOptional: podOptional,
        );

    test('unset, starts straight in before any Pod login', () async {
      expect(await skip(), isTrue);
    });

    test('unset, shows the login page once a Pod has been used', () async {
      await SolidPodLoginRecord.note();
      expect(await skip(), isFalse);
    });

    test('unset, never skips for an app that needs a Pod', () async {
      expect(await skip(podOptional: false), isFalse);
    });

    test("the app's own choice wins over the record", () async {
      expect(await skip(skipLogin: false), isFalse);
      await SolidPodLoginRecord.note();
      expect(await skip(skipLogin: true), isTrue);
    });
  });
}
