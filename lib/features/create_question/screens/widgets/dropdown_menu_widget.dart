import 'dart:collection';
import 'package:flutter/material.dart';

class DropdownMenuWidget extends StatefulWidget {
  const DropdownMenuWidget({
    super.key,
    required this.values,
    required this.hint,
    this.onChanged,
    this.onSaved,
    this.initialValue,
    this.validator,
    this.onClear
  });
  final List<String> values;
  final String hint;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String?>? onSaved;
  final String? initialValue;
  final FormFieldValidator<String?>? validator;
  final VoidCallback? onClear;
  @override
  State<DropdownMenuWidget> createState() => _DropdownMenuWidgetState();
}

typedef MenuEntry = DropdownMenuEntry<String>;

class _DropdownMenuWidgetState extends State<DropdownMenuWidget> {
  late final List<MenuEntry> menuEntries;
  String? dropdownValue;

  @override
  void initState() {
    super.initState();
    menuEntries = UnmodifiableListView<MenuEntry>(
      widget.values.map<MenuEntry>(
        (String name) => MenuEntry(value: name, label: name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      width: double.infinity,

      child: DropdownButtonFormField<String>(
        value: widget.initialValue,
        validator: widget.validator,
        onSaved: widget.onSaved,
        isExpanded: true,
        hint: Text(widget.hint),
        icon: const Icon(Icons.arrow_drop_down_sharp),
        onChanged: (value) {
          setState(() {
            dropdownValue = value;
          });
          widget.onChanged?.call(value);
        },
        items:
            widget.values.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
      ),
 
    );
  }
}
