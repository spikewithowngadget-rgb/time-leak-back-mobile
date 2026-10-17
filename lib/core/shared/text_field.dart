import 'package:flutter/material.dart';
import 'package:time_leak_flutter/core/extension/l10n_ext.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/core/resources/style.dart';

class AppTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool? enabled;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    this.enabled,
    this.onChanged,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscured;

  @override
  void initState() {
    super.initState();
    _obscured = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.widthByContext(12));
    final border = OutlineInputBorder(
      borderRadius: radius,
      borderSide: const BorderSide(color: AppColors.grey1),
    );

    return TextField(
      controller: widget.controller,
      obscureText: _obscured,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      enabled: widget.enabled,
      onChanged: widget.onChanged,
      style: AppStyle.style(context.widthByContext(16), color: AppColors.black),
      cursorColor: AppColors.brandColor1,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: AppStyle.style(context.widthByContext(16), color: AppColors.grey),
        filled: true,
        fillColor: (widget.enabled ?? true) ? Colors.white : AppColors.grey1.withValues(alpha: 0.5),
        contentPadding: EdgeInsets.symmetric(
          horizontal: context.widthByContext(16),
          vertical: context.heightByContext(18),
        ),
        enabledBorder: border,
        disabledBorder: border,
        focusedBorder: OutlineInputBorder(
          borderRadius: radius,
          borderSide: const BorderSide(color: AppColors.brandColor1, width: 2),
        ),
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: () => setState(() => _obscured = !_obscured),
                child: Padding(
                  padding: EdgeInsets.only(right: context.widthByContext(12)),
                  child: Icon(
                    _obscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: AppColors.grey,
                    size: context.widthByContext(22),
                  ),
                ),
              )
            : null,
        suffixIconConstraints: widget.isPassword
            ? BoxConstraints(
                minHeight: context.widthByContext(22),
                minWidth: context.widthByContext(34),
              )
            : null,
      ),
    );
  }
}
