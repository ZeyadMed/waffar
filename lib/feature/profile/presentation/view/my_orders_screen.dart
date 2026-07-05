import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/feature/cart/presentation/view/widgets/cart_search_bar.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/my_order_card_widget.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  String _filter = 'all';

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
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        LocalizedLabel(
                          text: 'profile_my_orders',
                          style: TextStyles.blackBold16.copyWith(fontSize: 20),
                        ),
                        _FilterDropdown(
                          value: _filter,
                          onChanged: (v) => setState(() => _filter = v ?? _filter),
                        ),
                      ],
                    ),
                    const Gap(16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      itemBuilder: (_, __) => const MyOrderCardWidget(),
                    ),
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

class _FilterDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const _FilterDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<String>(
        value: value,
        underline: const SizedBox(),
        isDense: true,
        icon: const Icon(Icons.keyboard_arrow_down, size: 18),
        items: [
          DropdownMenuItem(value: 'all', child: Text('orders_filter_beginning'.tr(), style: const TextStyle(fontSize: 13))),
          DropdownMenuItem(value: 'cancelled', child: Text('order_cancelled_status'.tr(), style: const TextStyle(fontSize: 13))),
        ],
        onChanged: onChanged,
      ),
    );
  }
}
