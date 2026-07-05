import 'package:flutter/material.dart';
import 'package:waffar/core/widget/app_bar_custom.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/track_order_form_widget.dart';

class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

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
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: TrackOrderFormWidget(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
