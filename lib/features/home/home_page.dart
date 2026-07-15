import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../ai_chat/ai_chat_panel.dart';
import '../basic_info/basic_info_form.dart';
import '../chart_editor/palace_grid.dart';
import '../settings/settings_page.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeController>();
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        actions: [
          IconButton(
            tooltip: '清空盘面',
            onPressed: controller.clearChart,
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: '设置',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsPage()),
            ),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: controller.isInitialized
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: isWide ? const _WideHomeLayout() : const _NarrowHomeLayout(),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}

class _WideHomeLayout extends StatelessWidget {
  const _WideHomeLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Expanded(
          flex: 3,
          child: SingleChildScrollView(
            child: Column(
              children: [
                BasicInfoForm(),
                SizedBox(height: 12),
                PalaceGrid(),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: const AiChatPanel(),
            ),
          ),
        ),
      ],
    );
  }
}

class _NarrowHomeLayout extends StatelessWidget {
  const _NarrowHomeLayout();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          BasicInfoForm(),
          SizedBox(height: 12),
          PalaceGrid(),
          SizedBox(height: 12),
          SizedBox(height: 520, child: AiChatPanel()),
        ],
      ),
    );
  }
}
