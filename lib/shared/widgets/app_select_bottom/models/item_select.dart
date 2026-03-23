class ItemSelect {
  final String label;
  final String value;

  ItemSelect({required this.label, required this.value});

  Map<String, dynamic> toJson() => {'label': label, 'value': value};

  @override
  String toString() => toJson().toString();
}
