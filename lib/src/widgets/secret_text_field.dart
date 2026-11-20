/// A text field for inputting secret text (e.g. password, security key etc.)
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
/// Authors: Dawei Chen

library;

import 'package:material_ui/material_ui.dart';

import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import 'package:solidui/src/constants/ui.dart';

/// A [StatefulWidget] for user to enter a secret text.

class SecretTextField extends StatefulWidget {
  /// Constructor.

  const SecretTextField({
    required this.fieldKey,
    required this.fieldLabel,
    required this.validateFunc,
    this.obscure = true,
    this.autofocus = false,
    this.onSubmitted,
    super.key,
  });

  /// The key of this text field (to be used in a form).

  final String fieldKey;

  /// The label text.

  final String fieldLabel;

  /// The verification function.

  final String? Function(String) validateFunc;

  /// Whether the entered text should be masked.
  ///
  /// Defaults to `true` so the field behaves as a secret/password input.

  final bool obscure;

  /// Whether the field takes the keyboard focus as soon as it appears.
  ///
  /// Set this on the first field of a dialog so the user can type straight
  /// away.

  final bool autofocus;

  /// Called when the user presses ENTER in the field.
  ///
  /// Lets a dialog treat ENTER as the same action as tapping its confirm
  /// button, or as a move to the next field.

  final VoidCallback? onSubmitted;

  @override
  State<SecretTextField> createState() => _SecretTextFieldState();
}

class _SecretTextFieldState extends State<SecretTextField> {
  bool _showSecret = false;

  @override
  Widget build(BuildContext context) {
    // The label text style using theme-aware colour.

    final style = TextStyle(
      color: SecurityThemeColors.labelGrey(context),
      letterSpacing: 1.5,
      fontSize: 13.0,
      fontWeight: FontWeight.bold,
    );

    // The suffix icon with theme-aware colour. Only secret fields offer a
    // show/hide toggle; plain-text fields have nothing to reveal.

    final iconColor = SecurityThemeColors.labelGrey(context);
    final icon = widget.obscure
        ? IconButton(
            icon: Icon(
              _showSecret ? Icons.visibility : Icons.visibility_off,
              color: iconColor,
            ),
            onPressed: () => setState(() {
              // Toggle the state to show/hide the secret.

              _showSecret = !_showSecret;
            }),

            // Does not participate in focus traversal (ignore TAB key).
            focusNode: FocusNode(skipTraversal: true),
          )
        : null;

    // The validator.

    final secretValidator = FormBuilderValidators.compose([
      FormBuilderValidators.required(),
      (val) => widget.validateFunc(val as String),
    ]);

    return FormBuilderTextField(
      name: widget.fieldKey,
      obscureText: widget.obscure && !_showSecret,
      autofocus: widget.autofocus,

      // For secret fields, suppress the brief character-reveal that macOS/iOS
      // shows while typing: TextInputType.visiblePassword disables the input
      // method's character preview without affecting obscureText behaviour.
      // Plain-text fields use the standard text keyboard.
      keyboardType: widget.obscure
          ? TextInputType.visiblePassword
          : TextInputType.text,
      enableSuggestions: false,
      autocorrect: false,
      decoration: InputDecoration(
        labelText: widget.fieldLabel.toUpperCase(),
        labelStyle: style,
        suffixIcon: icon,
      ),
      style: TextStyle(color: SecurityThemeColors.text(context)),
      cursorColor: SecurityThemeColors.primary(context),
      validator: secretValidator,

      // ENTER submits the field rather than being ignored, so a keyboard user
      // need not reach for the dialog's button.
      textInputAction: widget.onSubmitted == null ? null : TextInputAction.done,
      onSubmitted: widget.onSubmitted == null
          ? null
          : (_) => widget.onSubmitted!(),
    );
  }
}
