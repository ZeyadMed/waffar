import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/widget/app_bar_custom.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/edit_profile_avatar_widget.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/edit_profile_info_widget.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/edit_profile_password_widget.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              snap: true,
              pinned: false,
              primary: false,
              automaticallyImplyLeading: false,
              toolbarHeight: 64,
              backgroundColor: Colors.transparent,
              elevation: 0,
              flexibleSpace: const AppBarCustom(isLogoEnabled: false),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    LocalizedLabel(
                      text: 'edit_account',
                      style: TextStyles.blackBold16.copyWith(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                    const Gap(20),
                    const EditProfileAvatarWidget(),
                    const Gap(24),
                    const EditProfileInfoWidget(),
                    const Gap(16),
                    const EditProfilePasswordWidget(),
                    const Gap(30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
