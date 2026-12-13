import 'package:flutter/material.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/draft_controller.dart';
import 'package:share_it/models/device_draft.dart';
import 'package:share_it/screens/publish_device_screen.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/empty_message.dart';
import 'package:share_it/widgets/messages.dart';

/// Rascunhos de anúncios guardados no SQLite do telemóvel.
class DraftsScreen extends StatefulWidget {
  const DraftsScreen({super.key});

  @override
  State<DraftsScreen> createState() => _DraftsScreenState();
}

class _DraftsScreenState extends State<DraftsScreen> {
  DraftController? drafts;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (drafts == null) {
      final controller = AppScope.of(context).drafts;
      controller.addListener(refresh);
      drafts = controller;
    }
  }

  void refresh() => setState(() {});

  @override
  void dispose() {
    drafts?.removeListener(refresh);
    super.dispose();
  }

  Future<void> openDraft(DeviceDraft draft) async {
    final name = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => PublishDeviceScreen(
          devices: AppScope.of(context).devices,
          draft: draft,
        ),
      ),
    );
    if (!mounted) return;
    if (name != null) showSuccess(context, '«$name» foi publicado.');
  }

  Future<void> deleteDraft(DeviceDraft draft) async {
    final id = draft.id;
    if (id == null) return;
    final ok = await confirmAction(
      context,
      title: 'Apagar rascunho?',
      message: '«${draft.title}» é apagado deste telemóvel.',
      confirmLabel: 'Apagar',
      danger: true,
    );
    if (!ok || !mounted) return;
    await drafts?.delete(id);
    if (!mounted) return;
    showInfo(context, 'Rascunho apagado.');
  }

  @override
  Widget build(BuildContext context) {
    final list = drafts?.drafts ?? const <DeviceDraft>[];

    return Scaffold(
      appBar: AppBar(title: const Text('Rascunhos')),
      body: list.isEmpty
          ? const EmptyMessage(
              icon: Icons.edit_note,
              title: 'Não há rascunhos.',
              message:
                  'Em «Adicionar aparelho», toque em «Rascunho» para guardar '
                  'um anúncio e acabá-lo mais tarde.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (context, index) {
                final draft = list[index];
                final category = draft.category;
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: DeviceThumbnail(category: category ?? ''),
                    title: Text(draft.title, style: AppText.title3),
                    subtitle: Text(
                      '${category ?? 'Sem categoria'}\n${draft.updatedLabel}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      tooltip: 'Apagar rascunho',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => deleteDraft(draft),
                    ),
                    onTap: () => openDraft(draft),
                  ),
                );
              },
            ),
    );
  }
}
