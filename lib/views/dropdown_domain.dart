import 'package:flutter/material.dart';

class DropdownDomain extends StatefulWidget {
  const DropdownDomain({super.key, required this.list, required this.map});

  final List<String> list;
  final Map<String, int> map;

  @override
  State<DropdownDomain> createState() => _DropdownDomainState();
}

class _DropdownDomainState extends State<DropdownDomain> {
  late String dropdownValue;

  @override
  void initState() {
    super.initState();
    dropdownValue = widget.list.first;
    dropdownValue = widget.map.keys.first;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: dropdownValue,
      icon: const Icon(Icons.arrow_downward),
      elevation: 16,
      style: const TextStyle(color: Colors.deepPurple),
      underline: Container(height: 2, color: Colors.deepPurpleAccent),
      onChanged: (String? value) {
        // This is called when the user selects an item.
        setState(() {
          dropdownValue = value!;
        });
      },
      items: widget.list.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(value: value, child: Text(value));
      }).toList(),
    );
  }
}
