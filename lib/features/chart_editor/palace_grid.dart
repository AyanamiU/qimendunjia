import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/palace.dart';
import '../home/home_controller.dart';
import 'palace_cell_editor.dart';

class PalaceGrid extends StatelessWidget {
  const PalaceGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final chart = context.watch<HomeController>().chart;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('九宫盘面', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.02,
              ),
              itemCount: chart.palacesInDisplayOrder.length,
              itemBuilder: (context, index) {
                final palace = chart.palacesInDisplayOrder[index];
                return _PalaceTile(palace: palace);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PalaceTile extends StatelessWidget {
  const _PalaceTile({required this.palace});

  final Palace palace;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _showEditor(context),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colorScheme.outlineVariant),
          color: palace.index == 5 ? colorScheme.secondaryContainer.withValues(alpha: 0.45) : colorScheme.surface,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    palace.positionLabel,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.edit, size: 14),
              ],
            ),
            const Divider(height: 12),
            _Line(label: '神', value: palace.deity),
            _Line(label: '星', value: palace.star),
            _Line(label: '门', value: palace.door),
            _Line(label: '天', value: palace.heavenStem),
            _Line(label: '地', value: palace.earthStem),
          ],
        ),
      ),
    );
  }

  Future<void> _showEditor(BuildContext context) async {
    final updated = await showDialog<Palace>(
      context: context,
      builder: (_) => PalaceCellEditor(palace: palace),
    );
    if (updated != null && context.mounted) {
      await context.read<HomeController>().updatePalace(updated);
    }
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Text('$label：${value.trim().isEmpty ? '—' : value}', overflow: TextOverflow.ellipsis),
    );
  }
}
