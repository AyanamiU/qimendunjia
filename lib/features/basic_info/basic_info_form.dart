import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/date_time_format.dart';
import '../../models/qimen_basic_info.dart';
import '../home/home_controller.dart';

class BasicInfoForm extends StatelessWidget {
  const BasicInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeController>();
    final info = controller.chart.basicInfo;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('基础信息', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _TextFieldBox(
                  label: '姓名',
                  initialValue: info.name,
                  onChanged: (value) => _update(context, info.copyWith(name: value)),
                ),
                SizedBox(
                  width: 160,
                  child: DropdownButtonFormField<String>(
                    initialValue: info.gender,
                    decoration: const InputDecoration(labelText: '性别'),
                    items: const [
                      DropdownMenuItem(value: '男', child: Text('男')),
                      DropdownMenuItem(value: '女', child: Text('女')),
                      DropdownMenuItem(value: '未填', child: Text('未填')),
                    ],
                    onChanged: (value) => _update(context, info.copyWith(gender: value)),
                  ),
                ),
                _TextFieldBox(
                  label: '占事',
                  initialValue: info.purpose,
                  onChanged: (value) => _update(context, info.copyWith(purpose: value)),
                ),
                _TextFieldBox(
                  label: '地点',
                  initialValue: info.location,
                  onChanged: (value) => _update(context, info.copyWith(location: value)),
                ),
                SizedBox(
                  width: 260,
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDateTime(context, info),
                    icon: const Icon(Icons.schedule),
                    label: Text(formatDateTime(info.dateTime)),
                  ),
                ),
                _TextFieldBox(
                  label: '起局方式',
                  initialValue: info.startMethod,
                  width: 260,
                  onChanged: (value) => _update(context, info.copyWith(startMethod: value)),
                ),
                _TextFieldBox(
                  label: '阴阳遁',
                  initialValue: info.dunType,
                  onChanged: (value) => _update(context, info.copyWith(dunType: value)),
                ),
                _TextFieldBox(
                  label: '局数',
                  initialValue: info.juNumber,
                  onChanged: (value) => _update(context, info.copyWith(juNumber: value)),
                ),
                _TextFieldBox(
                  label: '干支',
                  initialValue: info.ganZhiText,
                  width: 260,
                  onChanged: (value) => _update(context, info.copyWith(ganZhiText: value)),
                ),
                _TextFieldBox(
                  label: '节气',
                  initialValue: info.jieQiText,
                  width: 260,
                  onChanged: (value) => _update(context, info.copyWith(jieQiText: value)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: info.question,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(labelText: '问题 / 补充说明'),
              onChanged: (value) => _update(context, info.copyWith(question: value)),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDateTime(BuildContext context, QimenBasicInfo info) async {
    final controller = context.read<HomeController>();
    final date = await showDatePicker(
      context: context,
      initialDate: info.dateTime,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (date == null || !context.mounted) {
      return;
    }

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(info.dateTime),
    );
    if (time == null) {
      return;
    }

    await controller.updateBasicInfo(
      info.copyWith(dateTime: DateTime(date.year, date.month, date.day, time.hour, time.minute)),
    );
  }

  void _update(BuildContext context, QimenBasicInfo info) {
    context.read<HomeController>().updateBasicInfo(info);
  }
}

class _TextFieldBox extends StatelessWidget {
  const _TextFieldBox({
    required this.label,
    required this.initialValue,
    required this.onChanged,
    this.width = 180,
  });

  final String label;
  final String initialValue;
  final ValueChanged<String> onChanged;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: TextFormField(
        initialValue: initialValue,
        decoration: InputDecoration(labelText: label),
        onChanged: onChanged,
      ),
    );
  }
}
