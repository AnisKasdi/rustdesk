import 'package:flutter/material.dart';

import '../../common.dart';
import '../../models/platform_model.dart';
import '../formatter/id_formatter.dart';

class PersonalDeviceShortcut extends StatefulWidget {
  const PersonalDeviceShortcut({super.key});

  @override
  State<PersonalDeviceShortcut> createState() => _PersonalDeviceShortcutState();
}

class _PersonalDeviceShortcutState extends State<PersonalDeviceShortcut> {
  static const _optionKey = 'personal-device-id';
  late String _id = bind.mainGetLocalOption(key: _optionKey);
  bool _editing = false;

  Future<void> _editDevice() async {
    setState(() => _editing = true);
    try {
      final id = await showDialog<String>(
        context: context,
        builder: (_) => _DeviceIdDialog(initialId: _id),
      );
      if (id == null) return;
      await bind.mainSetLocalOption(key: _optionKey, value: id);
      if (mounted) setState(() => _id = id);
    } finally {
      if (mounted) setState(() => _editing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = isAndroid ? 'Contrôler mon PC' : 'Contrôler mon téléphone';
    return Wrap(
      spacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ElevatedButton.icon(
          icon: Icon(isAndroid ? Icons.computer : Icons.smartphone),
          label: Text(label),
          onPressed: _editing
              ? null
              : _id.isEmpty
                  ? _editDevice
                  : () => connect(context, _id),
        ),
        if (_id.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Modifier l’appareil associé',
            onPressed: _editing ? null : _editDevice,
          ),
      ],
    );
  }
}

class _DeviceIdDialog extends StatefulWidget {
  const _DeviceIdDialog({required this.initialId});

  final String initialId;

  @override
  State<_DeviceIdDialog> createState() => _DeviceIdDialogState();
}

class _DeviceIdDialogState extends State<_DeviceIdDialog> {
  late String _id = widget.initialId;

  void _save() {
    if (_id.isNotEmpty) Navigator.of(context).pop(_id);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isAndroid ? 'Associer mon PC' : 'Associer mon téléphone'),
      content: TextFormField(
        initialValue: formatID(widget.initialId),
        autofocus: true,
        autocorrect: false,
        enableSuggestions: false,
        decoration: const InputDecoration(labelText: 'ID RustDesk'),
        textInputAction: TextInputAction.done,
        onChanged: (value) => setState(() => _id = trimID(value)),
        onFieldSubmitted: (_) => _save(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        if (widget.initialId.isNotEmpty)
          TextButton(
            onPressed: () => Navigator.of(context).pop(''),
            child: const Text('Dissocier'),
          ),
        TextButton(
          onPressed: _id.isEmpty ? null : _save,
          child: const Text('Enregistrer'),
        ),
      ],
    );
  }
}
