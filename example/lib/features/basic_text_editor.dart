/// A basic text editor to demonstrate read and write data to a private file in PODs.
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
/// Authors: Dawei Chen

import 'package:material_ui/material_ui.dart';
import 'package:rdf/rdf.dart';
import 'package:solidpod/solidpod.dart'
    show
        getWebId,
        isUserLoggedIn,
        tripleMapToTurtle,
        turtleToTripleMap,
        writePod;
import 'package:solidui/solidui.dart'
    show SolidScaffold, getKeyFromUserIfRequired;

import 'package:demopod/constants/app.dart';
import 'package:demopod/dialogs/alert.dart';

class BasicTextEditor extends StatefulWidget {
  const BasicTextEditor({
    required this.title,
    required this.fileName,
    required this.rawContent,
    required this.child,
    this.encrypted = true,
    super.key,
  });

  final String title;
  final String fileName; // file to be saved in Pods
  final String rawContent;

  final Widget child;
  final bool encrypted;

  @override
  State<BasicTextEditor> createState() => _BasicTextEditorState();
}

class _BasicTextEditorState extends State<BasicTextEditor> {
  final _controller = TextEditingController();
  bool _isLoading = false; // Loading indicator for data submission
  bool _isModified = false;

  @override
  void initState() {
    super.initState();
    _controller.text = _extractContent();
  }

  void _onTextChanged(String currentText) {
    setState(() {
      _isModified = true;
    });
  }

  Future<void> _alert(String msg) async => alert(context, msg);

  // Extract content
  String _extractContent() {
    if (widget.rawContent.trim().isEmpty) return '';
    final triples = turtleToTripleMap(widget.rawContent);
    assert(triples.length == 1);
    final map = triples[triples.keys.first];
    final pred = _rdfNS.withAttr(_contentPred).value;
    assert(map!.containsKey(pred));
    return map![pred];
  }

  // Save data to Pods
  Future<bool> _saveToPod() async {
    final text = _controller.text.trim();

    if (text.isEmpty) {
      await _alert('No data to submit');
      return false;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Write to Pod
      if (context.mounted) {
        if (!await isUserLoggedIn()) {
          await _alert('Please login to write data to your Pod');
          return false;
        }

        if (widget.encrypted) {
          if (!mounted) return false;
          await getKeyFromUserIfRequired(context, widget);
        }

        final webId = await getWebId();
        assert(webId != null);

        // Generate Turtle string
        final ttlStr = tripleMapToTurtle({
          URIRef(webId!): {
            _rdfNS.withAttr(_contentPred): text,
          }
        });

        try {
          await writePod(
            widget.fileName,
            ttlStr,
            encrypted: widget.encrypted,
            overwrite: true,
          );

          await _alert(
            'Successfully saved text to "${widget.fileName}" in Pods',
          );
          return true;
        } on Object catch (e, trace) {
          debugPrint(e.toString());
          debugPrint(trace.toString());

          await _alert('Something went wrong. Please try again!');
          return false;
        }
      }
    } on Exception catch (e) {
      debugPrint('Exception: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
    return false;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SolidScaffold(
      scaffoldAppBar: AppBar(
        title: Text(widget.title),
        backgroundColor: titleBackgroundColor,
        leadingWidth: 100,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: ElevatedButton(
              onPressed: _isModified
                  ? () async {
                      final saved = await _saveToPod();
                      if (saved) {
                        if (!context.mounted) return;
                        Navigator.pop(context);
                      }
                    }
                  : null,
              child: const Text(
                'Submit',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: _isLoading
          ? Center(
              child: const CircularProgressIndicator(),
            ) // Show loading indicator
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _controller,
                  onChanged: _onTextChanged,
                  maxLines: null,
                  autofocus: true,
                  decoration: const InputDecoration.collapsed(
                    hintText: 'Start typing...',
                  ),
                ),
              ),
            ),
      // ),
    );
  }
}

final _rdfNS = Namespace(ns: 'http://www.w3.org/1999/02/22-rdf-syntax-ns#');
const _contentPred = 'content';
