import 'package:flutter/material.dart';
import 'package:time_leak_flutter/core/extension/l10n_ext.dart';
import 'package:time_leak_flutter/core/resources/colors.dart';
import 'package:time_leak_flutter/core/resources/style.dart';

class PasswordRequirements extends StatelessWidget {
  final String password;

  const PasswordRequirements({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final checks = [
      _Check(l10n.password_reqMinLength(8), password.length >= 8),
      _Check(l10n.password_reqUppercase, password.contains(RegExp(r'[A-Z]'))),
      _Check(l10n.password_reqDigit, password.contains(RegExp(r'[0-9]'))),
      _Check(l10n.password_reqSpecial, password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=\[\]\\\/~`]'))),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final check in checks)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: context.widthByContext(20),
                  height: context.widthByContext(20),
                  decoration: BoxDecoration(
                    color: check.passed ? AppColors.green : Colors.transparent,
                    border: Border.all(
                      color: check.passed ? AppColors.green : AppColors.grey1,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: check.passed
                      ? Icon(Icons.check, size: context.widthByContext(14), color: Colors.white)
                      : null,
                ),
                SizedBox(width: context.widthByContext(10)),
                Text(
                  check.label,
                  style: AppStyle.style(
                    context.widthByContext(13),
                    color: check.passed ? AppColors.green : AppColors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Check {
  final String label;
  final bool passed;
  const _Check(this.label, this.passed);
}
