import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/helper/validators.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/widget/custom_button.dart';
import 'package:waffar/core/widget/custom_text_field.dart';

class EditProfilePasswordWidget extends StatefulWidget {
  const EditProfilePasswordWidget({super.key});

  @override
  State<EditProfilePasswordWidget> createState() =>
      _EditProfilePasswordWidgetState();
}

class _EditProfilePasswordWidgetState
    extends State<EditProfilePasswordWidget> {
  final _formKey = GlobalKey<FormState>();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmNewPasswordController = TextEditingController();

  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmNewPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LocalizedLabel(
              text: 'change_password_title',
              style: TextStyles.blackBold16,
              textAlign: TextAlign.start,
            ),
            const Gap(16),
            Customtextfield(
              hintText: 'old_password',
              textEditingController: _oldPasswordController,
              obscureText: _obscureOld,
              suffix: IconButton(
                onPressed: () => setState(() => _obscureOld = !_obscureOld),
                icon: Icon(
                  _obscureOld ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
              ),
            ),
            const Gap(12),
            Customtextfield(
              hintText: 'new_password',
              textEditingController: _newPasswordController,
              obscureText: _obscureNew,
              validator: Validators.passwordValidator,
              suffix: IconButton(
                onPressed: () => setState(() => _obscureNew = !_obscureNew),
                icon: Icon(
                  _obscureNew ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
              ),
            ),
            const Gap(12),
            Customtextfield(
              hintText: 'confirm_new_password',
              textEditingController: _confirmNewPasswordController,
              obscureText: _obscureConfirm,
              validator: (value) => Validators.repeatPasswordValidator(
                value: value,
                Password: _newPasswordController.text,
              ),
              suffix: IconButton(
                onPressed: () =>
                    setState(() => _obscureConfirm = !_obscureConfirm),
                icon: Icon(
                  _obscureConfirm ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey,
                ),
              ),
            ),
            const Gap(20),
            CustomButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {}
              },
              title: 'save'.tr(),
            ),
          ],
        ),
      ),
    );
  }
}
