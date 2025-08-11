import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/custom_text_field.dart';
import '../../../Widgets/drawer.dart';
import '../../../consts/colors.dart';
import '../../../provider/drawer_provider.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);
    final media = MediaQuery.of(context).size;

    return DrawerWidget(
      controller: drawerProvider.controller,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryOrange,
          title: const Text("Expenses", style: TextStyle(color: Colors.white)),
          leading: IconButton(
            color: Colors.white,
            onPressed: () => drawerProvider.toggleDrawer(),
            icon: ValueListenableBuilder<AdvancedDrawerValue>(
              valueListenable: drawerProvider.controller,
              builder: (_, value, __) {
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Icon(
                    value.visible ? Icons.clear : Icons.menu,
                    key: ValueKey<bool>(value.visible),
                  ),
                );
              },
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔍 Search & Filter
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _searchController,
                      hintText: 'Search expenses',
                      prefixIcon: Icons.search,
                      color: Colors.grey.shade100,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      onPressed: () {
                        // Open filter modal/screen
                      },
                      icon: const Icon(Icons.filter_list, color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// 💰 Summary cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _expenseSummaryCard("Total", "\$0", Colors.black),
                  _expenseSummaryCard("Paid", "\$0", Colors.green),
                  _expenseSummaryCard("Pending", "\$0", Colors.orange),
                ],
              ),

              const SizedBox(height: 30),

              /// 📄 Expense List Header
              const Text(
                "Recent Expenses",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              /// 📃 No Expense Yet
              Expanded(
                child: Center(
                  child: Text(
                    "No Expenses Yet!",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: media.width * 0.045,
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

  Widget _expenseSummaryCard(String title, String amount, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              amount,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
