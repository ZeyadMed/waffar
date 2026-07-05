import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/helper/validators.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/widget/custom_button.dart';
import 'package:waffar/core/widget/custom_phone_field.dart';
import 'package:waffar/core/widget/custom_text_field.dart';

class EditProfileInfoWidget extends StatefulWidget {
  const EditProfileInfoWidget({super.key});

  @override
  State<EditProfileInfoWidget> createState() => _EditProfileInfoWidgetState();
}

class _EditProfileInfoWidgetState extends State<EditProfileInfoWidget> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'mohamedfathy12@gmail.com');
  final _nameController = TextEditingController(text: 'Mohamed Fathy');
  final _cityController = TextEditingController();
  final _areaController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _cityController.dispose();
    _areaController.dispose();
    _addressController.dispose();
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
              text: 'edit_delivery_address',
              style: TextStyles.blackBold16,
              textAlign: TextAlign.start,
            ),
            const Gap(16),
            Customtextfield(
              hintText: 'email',
              textEditingController: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.emailValidator,
            ),
            const Gap(12),
            Customtextfield(
              hintText: 'full_name',
              textEditingController: _nameController,
              validator: Validators.displayNameValidator,
            ),
            const Gap(12),
            CustomPhoneField(
              controller: TextEditingController(),
              onChanged: (PhoneNumber phone) {},
            ),
            const Gap(12),
            Customtextfield(
              hintText: 'choose_city',
              textEditingController: _cityController,
            ),
            const Gap(12),
            Customtextfield(
              hintText: 'choose_area',
              textEditingController: _areaController,
            ),
            const Gap(12),
            Customtextfield(
              hintText: 'address_street',
              textEditingController: _addressController,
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
