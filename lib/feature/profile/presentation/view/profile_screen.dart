import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/widget/app_bar_custom.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/profile_card_widget.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/profile_pending_order_widget.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/profile_quick_actions_widget.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/profile_security_note_widget.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/profile_social_media_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
              flexibleSpace: AppBarCustom(isLogoEnabled: false),
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Gap(12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const ProfileCardWidget(),
                        const Gap(8),
                        const ProfileSecurityNoteWidget(),
                        const Gap(12),
                        const ProfileQuickActionsWidget(),
                        const Gap(12),
                        const ProfilePendingOrderWidget(),
                        const Gap(12),
                        const ProfileSocialMediaWidget(),
                        const Gap(20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
