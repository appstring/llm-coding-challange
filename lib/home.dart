import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:llm_coding_challanges/components/llm_service.dart';
import 'package:llm_coding_challanges/components/pase_color.dart';
import 'package:llm_coding_challanges/models/layoutInstructions.dart';


class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _DynamicUIHomePageState();
}

class _DynamicUIHomePageState extends State<Home> {
  final LlmService _llmService = LlmService();
  final TextEditingController _promptController = TextEditingController();

  Color _backgroundColor = Colors.blue;
  Color _fieldBackground = Colors.white;
  Color _fieldBorder = Colors.blue;
  Color _fieldText = Colors.black;
  Color _buttonBackground = Colors.blue.shade800;
  Color _buttonText = Colors.white;
  Color _labelText = Colors.white;

  void _resetUI() {
    setState(() {
      _backgroundColor = Colors.blue;
      _fieldBackground = Colors.white;
      _fieldBorder = Colors.blue;
      _fieldText = Colors.black;
      _buttonBackground = Colors.blue.shade800;
      _buttonText = Colors.white;
      _labelText = Colors.white;
    });
  }

  void _applyInstructions(LayoutInstructions instructions) {
    setState(() {
      if (instructions.background != null &&
          instructions.background!['color'] != null) {
        _backgroundColor = parseColor(instructions.background!['color']);
      }

      if (instructions.components != null) {
        for (var comp in instructions.components!) {
          final props = comp['properties'] ?? {};
          switch (comp['id']) {
            case 'field':
              if (props['background_color'] != null) {
                _fieldBackground = parseColor(props['background_color']);
              }
              if (props['border_color'] != null) {
                _fieldBorder = parseColor(props['border_color']);
              }
              if (props['text_color'] != null) {
                _fieldText = parseColor(props['text_color']);
              }
              break;
            case 'button':
              if (props['background_color'] != null) {
                _buttonBackground = parseColor(props['background_color']);
              }
              if (props['text_color'] != null) {
                _buttonText = parseColor(props['text_color']);
              }
              break;
            case 'label':
              if (props['text_color'] != null) {
                _labelText = parseColor(props['text_color']);
              }
              break;
          }
        }
      }
    });

    if (instructions.alert != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(instructions.alert!)));
    }
  }

  void _handlePromptSubmission() async {
    final prompt = _promptController.text;
    if (prompt.isEmpty) return;
    _promptController.clear();

    try {
      final jsonResponse = await _llmService.generateLayoutInstructions(prompt);
      final instructions = LayoutInstructions.fromJson(
        json.decode(jsonResponse),
      );
      if (instructions.reset == true) {
        _resetUI();
      } else {
        _applyInstructions(instructions);
      }
    } catch (_) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error processing request.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 100),
              Center(
                child: Text(
                  'My Profile',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 70),
              _buildLabel("Name:"),
              const SizedBox(height: 8),
              _buildInputField(hintText: ""),
              const SizedBox(height: 16),
              _buildLabel("Email:"),
              const SizedBox(height: 8),
              _buildInputField(hintText: ""),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 100),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _buttonBackground,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "[Save]",
                    style: TextStyle(color: _buttonText, fontSize: 16),
                  ),
                ),
              ),
              const Spacer(),
              _buildPromptInputBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(text, style: TextStyle(fontSize: 16, color: _labelText));
  }

  Widget _buildInputField({required String hintText}) {
    return Container(
      decoration: BoxDecoration(
        color: _fieldBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _fieldBorder, width: 2),
      ),
      child: TextField(
        style: TextStyle(color: _fieldText),
        decoration: InputDecoration(
          hintText: hintText,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildPromptInputBar() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _promptController,
        onSubmitted: (_) => _handlePromptSubmission(),
        decoration: InputDecoration(
          hintText: 'e.g., "make the background green"',
          suffixIcon: IconButton(
            icon: const Icon(Icons.send),
            onPressed: _handlePromptSubmission,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
