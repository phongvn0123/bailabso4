import 'package:flutter/material.dart';

class SortDropdown extends StatelessWidget {
  final String selectedSort;
  final Function(String?) onChanged;

  const SortDropdown({
    super.key,
    required this.selectedSort,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedSort,
      isExpanded: true,
      items: const [
        DropdownMenuItem(
          value: 'A-Z',
          child: Text('A-Z'),
        ),
        DropdownMenuItem(
          value: 'Z-A',
          child: Text('Z-A'),
        ),
        DropdownMenuItem(
          value: 'Year',
          child: Text('Year'),
        ),
        DropdownMenuItem(
          value: 'Rating',
          child: Text('Rating'),
        ),
      ],
      onChanged: onChanged,
    );
  }
}