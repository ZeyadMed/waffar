import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/feature/cart/presentation/view/widgets/cart_search_bar.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/recently_viewed_grid_widget.dart';

class RecentlyViewedScreen extends StatelessWidget {
  const RecentlyViewedScreen({super.key});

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
              flexibleSpace: const CartSearchBar(),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LocalizedLabel(
                      text: 'profile_recently_viewed',
                      style: TextStyles.blackBold16.copyWith(fontSize: 20),
                      textAlign: TextAlign.start,
                    ),
                    const Gap(10),
                    const RecentlyViewedGridWidget(),
                    const Gap(20),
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
