import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:provider/provider.dart';

import '../../../Widgets/custom_text_field.dart';
import '../../../Widgets/custom_button.dart';
import '../../../Widgets/drawer.dart';
import '../../../consts/colors.dart';
import '../../../provider/drawer_provider.dart';

class TextAndEmailBlastScreen extends StatefulWidget {
  const TextAndEmailBlastScreen({super.key});

  @override
  State<TextAndEmailBlastScreen> createState() => _TextAndEmailBlastScreenState();
}

class _TextAndEmailBlastScreenState extends State<TextAndEmailBlastScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  bool isSending = false;

  void sendBlast() async {
    final subject = _subjectController.text.trim();
    final message = _messageController.text.trim();

    if (subject.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Subject and message cannot be empty.")),
      );
      return;
    }

    setState(() => isSending = true);

    await Future.delayed(const Duration(seconds: 2)); // Simulate send

    setState(() => isSending = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Blast sent successfully!")),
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
          title: const Text("Text & Email Blast", style: TextStyle(color: Colors.white)),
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
                "Send Blast Message",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              CustomTextField(
                controller: _subjectController,
                hintText: 'Subject',
                prefixIcon: Icons.subject,
                color: Colors.grey.shade200,
              ),
              const SizedBox(height: 15),

              CustomTextField(
                controller: _messageController,
                hintText: 'Message',
                prefixIcon: Icons.message,
                color: Colors.grey.shade200,
              ),

              const SizedBox(height: 20),

              CustomButton(
                text: isSending ? 'Sending...' : 'Send Blast',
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
