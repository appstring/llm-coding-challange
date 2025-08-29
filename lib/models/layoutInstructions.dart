class LayoutInstructions {
  final Map<String, dynamic>? background;
  final List<dynamic>? components;
  final String? alert;
  final bool? reset;

  LayoutInstructions({this.background, this.components, this.alert, this.reset});

  factory LayoutInstructions.fromJson(Map<String, dynamic> json) {
    return LayoutInstructions(
      background: json['background'],
      components: json['components'],
      alert: json['alert'],
      reset: json['reset'],
    );
  }
}