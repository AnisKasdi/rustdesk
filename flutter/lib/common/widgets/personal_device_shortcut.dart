import 'package:flutter/material.dart';

import '../../common.dart';
import '../../models/platform_model.dart';
import '../formatter/id_formatter.dart';
import '../passerelle_theme.dart';

class PersonalDeviceShortcut extends StatefulWidget {
  const PersonalDeviceShortcut({super.key, this.onOpenScreenSharing});

  final VoidCallback? onOpenScreenSharing;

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
    final title = Row(
      children: [
        Image.asset('assets/passerelle-mark.webp', width: 40, height: 40),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Passerelle',
            style: TextStyle(
              color: PasserelleTheme.ink,
              fontFamily: 'Passerelle Serif',
              fontSize: 28,
              fontStyle: FontStyle.italic,
              height: 1.05,
            ),
          ),
        ),
      ],
    );
    final controls = Wrap(
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ElevatedButton.icon(
          icon: Icon(isAndroid ? Icons.computer : Icons.smartphone, size: 18),
          label: Text(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: PasserelleTheme.gold,
            foregroundColor: PasserelleTheme.background,
            disabledForegroundColor: PasserelleTheme.muted,
            disabledBackgroundColor: PasserelleTheme.line,
            shadowColor: PasserelleTheme.rose,
            elevation: 4,
            shape: const RoundedRectangleBorder(),
            minimumSize: const Size(0, 42),
          ),
          onPressed: _editing
              ? null
              : _id.isEmpty
                  ? _editDevice
                  : () => connect(context, _id),
        ),
        if (_id.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: PasserelleTheme.lilac),
            tooltip: 'Modifier l’appareil associé',
            onPressed: _editing ? null : _editDevice,
          ),
        if (widget.onOpenScreenSharing != null)
          TextButton.icon(
            icon: const Icon(Icons.screen_share_outlined, size: 18),
            label: Text(translate('Share Screen')),
            onPressed: widget.onOpenScreenSharing,
            style: TextButton.styleFrom(foregroundColor: PasserelleTheme.lilac),
          ),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: PasserelleTheme.panel,
        border: Border.all(color: PasserelleTheme.line),
        boxShadow: const [
          BoxShadow(color: PasserelleTheme.shadow, offset: Offset(4, 4)),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 420;
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (constraints.maxWidth >= 300)
                  Row(
                    children: [
                      Expanded(child: title),
                      const SizedBox(width: 8),
                      Image.asset(
                        'assets/passerelle-cabin.webp',
                        width: wide ? 190 : constraints.maxWidth * .31,
                        height: wide ? 86 : 54,
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                    ],
                  )
                else
                  title,
                const SizedBox(height: 8),
                controls,
              ],
            ),
          );
        },
      ),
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
