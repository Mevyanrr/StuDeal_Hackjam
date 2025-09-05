import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:studeal/widgets/colors.dart';
import 'package:studeal/providers/textfield_provider.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final IconData? prefIcon;
  final String text;
  final IconData? suffixIcon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;

  const CustomTextField({
    super.key,
    required this.text,
    required this.prefIcon,
    required this.hintText,
    this.suffixIcon,
    this.isPassword = false,
    required this.controller,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 1,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TextFieldProvider>(context);

    final size = MediaQuery.of(context).size;
    final sizewidth = size.width;
    final sizeheight = size.height;
    final fullheight = 917;
    final fullwidth = 412;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          style: TextStyle(
            fontSize: sizewidth * 16 / fullwidth,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextField(
          controller: widget.controller,
          maxLines: widget.maxLines,
          keyboardType:
              widget.keyboardType ??
              (widget.maxLines == 1
                  ? TextInputType.text
                  : TextInputType.multiline),
          inputFormatters: widget.inputFormatters,
          obscureText: widget.isPassword ? obscureText : false,
          onChanged: (value) {
            provider.updateText(widget.text, value);
          },

          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: widget.prefIcon != null
                ? Icon(
                    widget.prefIcon,
                    color: provider.isFilled(widget.text) ? studeal : grey,
                  )
                : null,
            contentPadding: widget.prefIcon == null
                ? const EdgeInsets.symmetric(horizontal: 12, vertical: 16)
                : null,

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: provider.isFilled(widget.text) ? studeal : grey,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: provider.isFilled(widget.text) ? studeal : grey,
                width: 2,
              ),
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility_off : Icons.visibility,
                      color: provider.isFilled(widget.text) ? studeal : grey,
                    ),
                    onPressed: () {
                      setState(() {
                        obscureText = !obscureText;
                      });
                    },
                  )
                : widget.suffixIcon != null
                ? Icon(
                    widget.suffixIcon,
                    color: provider.isFilled(widget.text) ? studeal : grey,
                  )
                : null,
          ),
        ),
        SizedBox(height: sizeheight * 10 / fullheight),
      ],
    );
  }
}
