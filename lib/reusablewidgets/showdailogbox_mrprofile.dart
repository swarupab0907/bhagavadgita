import 'package:flutter/material.dart';

class ReusableRadioDialog extends StatelessWidget {
  final String title;
  final List<String> options;
  final String selectedValue;

  const ReusableRadioDialog({
    super.key,
    required this.title,
    required this.options,
    required this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    String selectedOption = selectedValue;

    return StatefulBuilder(
      builder: (context, setState) {
        return AlertDialog(
          title: Text(title),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: options.map((option) {
              return RadioListTile<String>(
                title: Text(option),
                value: option,
                groupValue: selectedOption,

                onChanged: (value) {
                  setState(() {
                    selectedOption = value!;
                  });
                },
              );
            }).toList(),
          ),
actions: [
  TextButton(
    onPressed: () {
      Navigator.pop(context, selectedOption);
    },
    child: const Text('Done'),
  ),
],
        );
      },
    );
  }
}