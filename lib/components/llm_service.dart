
import 'dart:convert';

class LlmService {
  Future<String> generateLayoutInstructions(String prompt) async {
    final sanitized = prompt.trim().toLowerCase();

    switch (sanitized) {
      case "make the background red":
        return json.encode(_buildTheme(
          bg: "#F44336",
          fieldBg: "#FFCDD2",
          border: "#D32F2F",
          fieldText: "#B71C1C",
          buttonBg: "#C62828",
          buttonText: "#FFFFFF",
          labelText: "#FFFFFF",
        ));
      case "make the background green":
        return json.encode(_buildTheme(
          bg: "#4CAF50",
          fieldBg: "#C8E6C9",
          border: "#4CAF50",
          fieldText: "#1B5E20",
          buttonBg: "#388E3C",
          buttonText: "#FFFFFF",
          labelText: "#FFFFFF",
        ));
      case "make the background blue":
        return json.encode(_buildTheme(
          bg: "#2196F3",
          fieldBg: "#BBDEFB",
          border: "#1976D2",
          fieldText: "#0D47A1",
          buttonBg: "#1565C0",
          buttonText: "#FFFFFF",
          labelText: "#FFFFFF",
        ));
      case "make the background yellow":
        return json.encode(_buildTheme(
          bg: "#FFEB3B",
          fieldBg: "#FFF9C4",
          border: "#FBC02D",
          fieldText: "#F57F17",
          buttonBg: "#F9A825",
          buttonText: "#000000",
          labelText: "#000000",
        ));
      case "make the background purple":
        return json.encode(_buildTheme(
          bg: "#9C27B0",
          fieldBg: "#E1BEE7",
          border: "#7B1FA2",
          fieldText: "#4A148C",
          buttonBg: "#6A1B9A",
          buttonText: "#FFFFFF",
          labelText: "#FFFFFF",
        ));
      case "make the background orange":
        return json.encode(_buildTheme(
          bg: "#FF9800",
          fieldBg: "#FFE0B2",
          border: "#F57C00",
          fieldText: "#E65100",
          buttonBg: "#EF6C00",
          buttonText: "#000000",
          labelText: "#000000",
        ));
      case "make the background pink":
        return json.encode(_buildTheme(
          bg: "#E91E63",
          fieldBg: "#F8BBD0",
          border: "#C2185B",
          fieldText: "#880E4F",
          buttonBg: "#AD1457",
          buttonText: "#FFFFFF",
          labelText: "#FFFFFF",
        ));
      case "change to dark mode":
        return json.encode(_buildTheme(
          bg: "#000000",
          fieldBg: "#212121",
          border: "#616161",
          fieldText: "#FFFFFF",
          buttonBg: "#424242",
          buttonText: "#FFFFFF",
          labelText: "#FFFFFF",
        ));
      case "reset":
        return json.encode({"reset": true});
      default:
        return json.encode({
          "alert": "Sorry, I don't recognize that command.",
        });
    }
  }

  Map<String, dynamic> _buildTheme({
    required String bg,
    required String fieldBg,
    required String border,
    required String fieldText,
    required String buttonBg,
    required String buttonText,
    required String labelText,
  }) {
    return {
      "background": {"color": bg},
      "components": [
        {
          "id": "field",
          "properties": {
            "background_color": fieldBg,
            "border_color": border,
            "text_color": fieldText
          }
        },
        {
          "id": "button",
          "properties": {
            "background_color": buttonBg,
            "text_color": buttonText
          }
        },
        {
          "id": "label",
          "properties": {"text_color": labelText}
        }
      ]
    };
  }
}
