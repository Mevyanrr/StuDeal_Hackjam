import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dropdown_button2/dropdown_button2.dart'; 
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/providers/textfield_provider.dart';

class DropdownTextfield extends StatefulWidget {
  final String hintTxt;
  final IconData prevIcon;
  final String fieldKey;
  final ValueChanged<String?> onChanged;
  final List<String> options;
  final String judul;

  const DropdownTextfield({
    super.key,
    required this.hintTxt,
    required this.prevIcon,
    required this.fieldKey,
    required this.onChanged,
    required this.options,
    required this.judul,
  });

  @override
  State<DropdownTextfield> createState() => _DropdownTextfieldState();
}

class _DropdownTextfieldState extends State<DropdownTextfield> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TextFieldProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.judul,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField2<String>(
                isExpanded: true,
                value: selectedValue,
                hint: Text(widget.hintTxt),
                items: widget.options
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            overflow: TextOverflow.ellipsis, 
                          ),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    selectedValue = val;
                  });
                  provider.updateText(widget.fieldKey, val ?? '');
                  widget.onChanged(val);
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    widget.prevIcon,
                    color: provider.isFilled(widget.fieldKey) ? studeal : grey,
                  ),
                 enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: provider.isFilled(widget.fieldKey) ? studeal : grey,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: provider.isFilled(widget.fieldKey) ? studeal : grey,
                width: 2,
              ),
            ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                dropdownStyleData: DropdownStyleData(
                  maxHeight: 200, // ⬅️ Batas tinggi dropdown biar scrollable
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
