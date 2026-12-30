import '../utils/validators.dart';
import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import '../extensions/amount_formatter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/custom_text_form_field.dart';
import '../../translations/generated/translations.g.dart';
import '../../features/settings/models/app_user_pref.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../features/settings/presentation/manager/settings_cubit.dart';

class AmountInput extends StatefulWidget {
  final bool centered;
  final double fontSize;
  final ValueChanged<String?>? onChanged;
  final TextEditingController? controller;

  const AmountInput({
    super.key,
    this.controller,
    this.onChanged,
    this.centered = true,
    this.fontSize = 44,
  });

  @override
  State<AmountInput> createState() => _AmountInputState();
}

class _AmountInputState extends State<AmountInput> {
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    // الضغط في أي مكان في السطر يفتح الكيبورد
    return TextFieldTapRegion(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _focusNode.requestFocus,
        child: Row(
          spacing: 6.w,
          textDirection: TextDirection.ltr,
          textBaseline: TextBaseline.alphabetic,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          // في النص، أو في بداية الكارت (يمين في العربي)
          mainAxisAlignment: widget.centered
              ? MainAxisAlignment.center
              : isRtl
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: [
            const _Currency(),
            Flexible(
              child: _Input(
                focusNode: _focusNode,
                centered: widget.centered,
                fontSize: widget.fontSize,
                onChanged: widget.onChanged,
                controller: widget.controller,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  final bool centered;
  final double fontSize;
  final FocusNode focusNode;
  final ValueChanged<String?>? onChanged;
  final TextEditingController? controller;

  const _Input({
    required this.focusNode,
    required this.centered,
    required this.fontSize,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: centered ? 60.w : 0),
        child: MTextFormField(
          dense: true,
          height: 1.2,
          bordered: false,
          fontSize: fontSize,
          focusNode: focusNode,
          onChanged: onChanged,
          controller: controller,
          textAlign: TextAlign.center,
          validator: Validators.decimal,
          hintText: context.t.core.amountHint,
          inputFormatters: [LocalizedNumberFormatter()],
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
      ),
    );
  }
}

class _Currency extends StatelessWidget {
  const _Currency();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocSelector<SettingsCubit, AppUserPref, String>(
      selector: (s) => s.currency.symbol ?? s.currency.code,
      builder: (_, code) => Transform.translate(
        offset: Offset(0, 2.h), // increase to move the currency lower
        child: CustomText(
          code,
          size: 15,
          type: AppFont.body,
          weight: FontWeight.w500,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
