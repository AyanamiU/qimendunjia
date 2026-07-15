import 'package:flutter/material.dart';

import '../../models/palace.dart';

class PalaceCellEditor extends StatefulWidget {
  const PalaceCellEditor({super.key, required this.palace});

  final Palace palace;

  @override
  State<PalaceCellEditor> createState() => _PalaceCellEditorState();
}

class _PalaceCellEditorState extends State<PalaceCellEditor> {
  late final TextEditingController _heavenStemController;
  late final TextEditingController _earthStemController;
  late final TextEditingController _starController;
  late final TextEditingController _doorController;
  late final TextEditingController _deityController;
  late final TextEditingController _hiddenStemController;
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _heavenStemController = TextEditingController(text: widget.palace.heavenStem);
    _earthStemController = TextEditingController(text: widget.palace.earthStem);
    _starController = TextEditingController(text: widget.palace.star);
    _doorController = TextEditingController(text: widget.palace.door);
    _deityController = TextEditingController(text: widget.palace.deity);
    _hiddenStemController = TextEditingController(text: widget.palace.hiddenStem);
    _notesController = TextEditingController(text: widget.palace.notes);
  }

  @override
  void dispose() {
    _heavenStemController.dispose();
    _earthStemController.dispose();
    _starController.dispose();
    _doorController.dispose();
    _deityController.dispose();
    _hiddenStemController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('编辑 ${widget.palace.positionLabel}'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _Field(controller: _deityController, label: '八神'),
                  _Field(controller: _starController, label: '九星'),
                  _Field(controller: _doorController, label: '八门'),
                  _Field(controller: _heavenStemController, label: '天盘'),
                  _Field(controller: _earthStemController, label: '地盘'),
                  _Field(controller: _hiddenStemController, label: '隐干'),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _notesController,
                minLines: 2,
                maxLines: 4,
                decoration: const InputDecoration(labelText: '备注'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('取消')),
        FilledButton(onPressed: _save, child: const Text('保存')),
      ],
    );
  }

  void _save() {
    Navigator.of(context).pop(
      widget.palace.copyWith(
        heavenStem: _heavenStemController.text,
        earthStem: _earthStemController.text,
        star: _starController.text,
        door: _doorController.text,
        deity: _deityController.text,
        hiddenStem: _hiddenStemController.text,
        notes: _notesController.text,
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.controller, required this.label});

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
