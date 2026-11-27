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
        Image.asset('assets/gumo-connect-icon.webp', width: 40, height: 40),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            gumoAppName,
            style: TextStyle(
              color: PasserelleTheme.ink,
              fontFamily: 'Passerelle Serif',
              fontSize: 26,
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
            shadowColor: PasserelleTheme.red,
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
            icon: const Icon(Icons.edit_outlined, color: PasserelleTheme.sea),
            tooltip: 'Modifier l’appareil associé',
            onPressed: _editing ? null : _editDevice,
          ),
        if (widget.onOpenScreenSharing != null)
          TextButton.icon(
            icon: const Icon(Icons.screen_share_outlined, size: 18),
            label: Text(translate('Share Screen')),
            onPressed: widget.onOpenScreenSharing,
            style: TextButton.styleFrom(foregroundColor: PasserelleTheme.sea),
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
          final wide = !isAndroid && constraints.maxWidth >= 395;
          final art = Image.asset(
            'assets/gumo-connect-islands.webp',
            fit: BoxFit.cover,
            excludeFromSemantics: true,
          );
          final details = Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [title, const SizedBox(height: 8), controls],
            ),
          );
          if (wide) {
            final imageWidth =
                (constraints.maxWidth * .40).clamp(152.0, 260.0).toDouble();
            return Row(
              children: [
                Expanded(child: details),
                SizedBox(width: imageWidth, height: imageWidth / 2, child: art),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              AspectRatio(aspectRatio: 2, child: art),
              details,
            ],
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
