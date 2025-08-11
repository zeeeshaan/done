import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/drawer.dart';
import '../../../Widgets/custom_text_field.dart';
import '../../../consts/colors.dart';
import '../../../provider/drawer_provider.dart';

class Invoices extends StatefulWidget {
  const Invoices({super.key});

  @override
  State<Invoices> createState() => _InvoicesState();
}

class _InvoicesState extends State<Invoices> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);
    final media = MediaQuery.of(context).size;

    return DrawerWidget(
      controller: drawerProvider.controller,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryOrange,
          title: const Text("Invoices", style: TextStyle(color: Colors.white)),
          leading: IconButton(
            color: Colors.white,
            onPressed: () => drawerProvider.toggleDrawer(),
            icon: ValueListenableBuilder<AdvancedDrawerValue>(
              valueListenable: drawerProvider.controller,
              builder: (_, value, __) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Semantics(
                    label: 'Menu',
                    onTapHint: 'expand drawer',
                    child: Icon(
                      value.visible ? Icons.clear : Icons.menu,
                      key: ValueKey<bool>(value.visible),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// 🔍 Search & Sort Row
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: CustomTextField(
                      controller: _searchController,
                      hintText: 'Search Estimate',
                      prefixIcon: Icons.search,
                      color: Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: const Text(
                        "Sort",
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              /// 🗂 Tab Bar
              TabBar(
                controller: _tabController,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                indicatorColor: Colors.black,
                tabs: const [
                  Tab(text: 'Pending (0)'),
                  Tab(text: 'Paid (0)'),
                  Tab(text: 'Recurring (0)'),
                ],
              ),
              const SizedBox(height: 40),

              /// TabBarView (even if static, needed to avoid errors)
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: List.generate(
                    3,
                        (index) => Center(
                      child: Text(
                        "No Data Found!",
                        style: TextStyle(
                          color: Colors.grey.shade800,
                          fontWeight: FontWeight.w600,
                          fontSize: media.width * 0.045,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
