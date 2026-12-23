/// Tests for which buttons the SolidLogin page offers, and whether it can
/// be closed into the app without a Pod.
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
import 'package:material_ui/material_ui.dart';

import 'package:solidui/solidui.dart';

// 20261223 gjw CONTINUE is no longer drawn. These test what replaced it:
// whether the app can be used without a Pod, which offers the login page's
// close button and the settings dialogue's Login Page choice.

SolidLogin _login({bool podOptional = true, bool? required}) => SolidLogin(
  clientId: 'https://example.org/client-profile.jsonld',
  redirectUris: const ['http://localhost:4400/redirect.html'],
  podOptional: podOptional,
  // ignore: deprecated_member_use_from_same_package
  required: required,
  child: const SizedBox(),
);

void main() {
  test('INFO is hidden, LOGIN and REGISTER shown, by default', () {
    expect(const InfoButtonStyle().visible, isFalse);
    expect(const LoginButtonStyle().visible, isTrue);
    expect(const RegisterButtonStyle().visible, isTrue);
  });

  test('an app can be used without a Pod by default', () {
    expect(_login().podOptional, isTrue);
    expect(_login().usableWithoutPod, isTrue);
  });

  test('an app that needs a Pod says so with podOptional: false', () {
    expect(_login(podOptional: false).usableWithoutPod, isFalse);
  });

  test('the deprecated required, when given, still decides', () {
    expect(_login(required: true).usableWithoutPod, isFalse);
    expect(
      _login(podOptional: false, required: false).usableWithoutPod,
      isTrue,
    );
  });
}
