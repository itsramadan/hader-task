class SelectOption {
  final dynamic value;
  final String label;
  final String? subLabel;
  final String? icon;
  final int? id;
  bool isSelected = false;
  SelectOption(this.value, this.label, {this.subLabel = "",this.isSelected = false, this.icon, this.id});
}