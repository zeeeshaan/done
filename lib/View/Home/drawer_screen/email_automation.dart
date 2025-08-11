import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/custom_button.dart';
import '../../../Widgets/drawer.dart';
import '../../../consts/colors.dart';
import '../../../provider/drawer_provider.dart';

class EmailAutomationScreen extends StatefulWidget {
  const EmailAutomationScreen({super.key});

  @override
  State<EmailAutomationScreen> createState() => _EmailAutomationScreenState();
}

class _EmailAutomationScreenState extends State<EmailAutomationScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  String selectedSegment = 'All Clients';
  bool isSending = false;

  final List<String> segments = [
    'All Clients',
    'Leads',
    'Past Customers',
    'Subscribers',
  ];

  void sendEmail() async {
    final subject = _subjectController.text.trim();
    final message = _messageController.text.trim();

    if (subject.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Subject and message cannot be empty.")),
      );
      return;
    }

    setState(() => isSending = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => isSending = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Email sent successfully!")),
    );

    _subjectController.clear();
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final drawerProvider = Provider.of<DrawerProvider>(context, listen: false);

    return DrawerWidget(
      controller: drawerProvider.controller,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryOrange,
          title: const Text("Email Automation", style: TextStyle(color: Colors.white)),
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
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Send Automated Email",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              TextField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  labelText: "Subject",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: selectedSegment,
                items: segments
                    .map((segment) => DropdownMenuItem(
                  value: segment,
                  child: Text(segment),
                ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedSegment = value);
                  }
                },
                decoration: const InputDecoration(
                  labelText: "Send To",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),

              TextField(
                controller: _messageController,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: "Message",
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              CustomButton(
                text: isSending ? 'Sending...' : 'Send Email',
                width: double.infinity,
                onPressed: (){}
              ),
            ],
          ),
        ),
      ),
    );
  }
}
