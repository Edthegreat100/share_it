import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_it/app_scope.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/data/api_client.dart';
import 'package:share_it/data/local_database.dart';
import 'package:share_it/data/options.dart';
import 'package:share_it/models/device_draft.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/device_photo.dart';
import 'package:share_it/models/picked_photo.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/app_buttons.dart';
import 'package:share_it/widgets/app_fields.dart';
import 'package:share_it/widgets/device_card.dart';
import 'package:share_it/widgets/messages.dart';

/// Formulário do anúncio. Serve para três casos:
/// - publicar um aparelho novo;
/// - continuar um rascunho guardado no telemóvel ([draft]);
/// - editar um anúncio já publicado ([editing]).
/// Devolve o nome do aparelho com Navigator.pop quando corre bem.
class PublishDeviceScreen extends StatefulWidget {
  final DeviceController devices;
  final DeviceListing? editing;
  final DeviceDraft? draft;

  const PublishDeviceScreen({
    super.key,
    required this.devices,
    this.editing,
    this.draft,
  });

  @override
  State<PublishDeviceScreen> createState() => _PublishDeviceScreenState();
}

class _PublishDeviceScreenState extends State<PublishDeviceScreen> {
  final formKey = GlobalKey<FormState>();
  final brandController = TextEditingController();
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  String? category;
  String? condition;
  String? area;

  /// id do rascunho no SQLite (null enquanto não for guardado).
  int? draftId;
  bool sending = false;

  // Fotografias: as que já estão no servidor (ao editar) e as novas.
  static const maxPhotos = 5;
  final picker = ImagePicker();
  List<DevicePhoto> keptPhotos = [];
  final List<String> removedPhotoIds = [];
  final List<PickedPhoto> newPhotos = [];

  int get photoCount => keptPhotos.length + newPhotos.length;

  bool get isEditing => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final device = widget.editing;
    final draft = widget.draft;
    if (device != null) {
      brandController.text = device.brand;
      nameController.text = device.model.isEmpty ? device.name : device.model;
      descriptionController.text = device.description == 'Sem descrição.'
          ? ''
          : device.description;
      priceController.text = '${device.pricePerDay}';
      category = device.category;
      condition = device.condition.isEmpty ? null : device.condition;
      area = device.area == 'Sem zona' ? null : device.area;
      keptPhotos = List.of(device.photos);
    } else if (draft != null) {
      draftId = draft.id;
      brandController.text = draft.brand;
      nameController.text = draft.model;
      descriptionController.text = draft.description;
      priceController.text = draft.price;
      category = draft.category;
      condition = draft.condition;
      area = draft.area;
    }
    // Um valor que não está na lista faria o dropdown falhar.
    if (!widget.devices.categories.contains(category)) category = null;
  }

  @override
  void dispose() {
    brandController.dispose();
    nameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.dispose();
  }

  /// Opções do dropdown, incluindo o valor atual se não for um dos habituais.
  List<String> withCurrent(List<String> options, String? current) {
    if (current == null || options.contains(current)) return options;
    return [...options, current];
  }

  String get deviceTitle {
    final brand = brandController.text.trim();
    final name = nameController.text.trim();
    return brand.isEmpty || name.toLowerCase().startsWith(brand.toLowerCase())
        ? name
        : '$brand $name';
  }

  /// Escolhe uma fotografia da galeria ou tira uma com a câmara.
  Future<void> pickPhoto(ImageSource source) async {
    if (photoCount >= maxPhotos) {
      showInfo(context, 'Cada anúncio tem no máximo $maxPhotos fotografias.');
      return;
    }
    try {
      final file = await picker.pickImage(
        source: source,
        maxWidth: 1280,
        imageQuality: 75,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      final name = file.name.toLowerCase();
      final extension = name.endsWith('.png')
          ? 'png'
          : name.endsWith('.webp')
          ? 'webp'
          : 'jpg';
      if (!mounted) return;
      setState(() {
        newPhotos.add(PickedPhoto(bytes: bytes, extension: extension));
      });
    } catch (_) {
      if (!mounted) return;
      showError(context, 'Não foi possível abrir a câmara ou a galeria.');
    }
  }

  void removeKeptPhoto(DevicePhoto photo) {
    setState(() {
      keptPhotos.remove(photo);
      removedPhotoIds.add(photo.id);
    });
  }

  void removeNewPhoto(PickedPhoto photo) {
    setState(() => newPhotos.remove(photo));
  }

  Widget photoTile({required Widget image, required VoidCallback onRemove}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Stack(
        children: [
          Container(
            width: 96,
            height: 96,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
            child: image,
          ),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              tooltip: 'Tirar fotografia',
              onPressed: onRemove,
              style: IconButton.styleFrom(backgroundColor: Colors.white),
              icon: const Icon(Icons.close, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPhotos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (photoCount > 0)
          SizedBox(
            height: 96,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final photo in keptPhotos)
                  photoTile(
                    image: DevicePhotoView(
                      category: category ?? '',
                      url: photo.url,
                    ),
                    onRemove: () => removeKeptPhoto(photo),
                  ),
                for (final photo in newPhotos)
                  photoTile(
                    image: Image.memory(photo.bytes, fit: BoxFit.cover),
                    onRemove: () => removeNewPhoto(photo),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: 'Galeria',
                onPressed: () => pickPhoto(ImageSource.gallery),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SecondaryButton(
                label: 'Câmara',
                onPressed: () => pickPhoto(ImageSource.camera),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '$photoCount de $maxPhotos fotografias'
          '${isEditing ? '' : ' · não ficam guardadas no rascunho'}',
          style: AppText.caption,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  /// Guarda o que já está escrito no SQLite, mesmo incompleto.
  Future<void> saveDraft() async {
    final drafts = AppScope.of(context).drafts;
    try {
      final draft = DeviceDraft(
        id: draftId,
        userId: drafts.userId,
        brand: brandController.text.trim(),
        model: nameController.text.trim(),
        category: category,
        condition: condition,
        description: descriptionController.text.trim(),
        price: priceController.text.trim(),
        area: area,
        updatedAt: DateTime.now(),
      );
      final id = await drafts.save(draft);
      if (!mounted) return;
      setState(() => draftId = id);
      showSuccess(context, 'Rascunho guardado no telemóvel.');
    } on LocalDataException catch (error) {
      if (!mounted) return;
      showError(context, error.message);
    } catch (_) {
      if (!mounted) return;
      showError(context, 'Não foi possível guardar o rascunho.');
    }
  }

  Future<void> submit() async {
    if (sending) return;
    if (!formKey.currentState!.validate()) {
      showError(
        context,
        'Há campos por preencher. Veja as mensagens a vermelho.',
      );
      return;
    }

    final title = deviceTitle;
    final price = int.parse(priceController.text.trim());
    final ok = await confirmAction(
      context,
      title: isEditing ? 'Guardar alterações?' : 'Publicar aparelho?',
      message: '$title\n$category · $condition\n$price € / dia · zona: $area',
      confirmLabel: isEditing ? 'Guardar' : 'Publicar',
    );
    if (!ok || !mounted) return;

    final drafts = AppScope.of(context).drafts;
    final description = descriptionController.text.trim();
    setState(() => sending = true);
    var failedPhotos = 0;
    try {
      final device = widget.editing;
      if (device != null) {
        failedPhotos = await widget.devices.update(
          device.id,
          brand: brandController.text.trim(),
          name: nameController.text.trim(),
          category: category ?? '',
          pricePerDay: price,
          area: area ?? '',
          condition: condition ?? '',
          description: description,
          newPhotos: newPhotos,
          removedPhotoIds: removedPhotoIds,
        );
      } else {
        failedPhotos = await widget.devices.publish(
          brand: brandController.text.trim(),
          name: nameController.text.trim(),
          category: category ?? '',
          pricePerDay: price,
          area: area ?? '',
          condition: condition ?? '',
          description: description,
          photos: newPhotos,
        );
      }
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() => sending = false);
      showError(context, error.message);
      return;
    }

    // Publicado: o rascunho já não é preciso.
    final id = draftId;
    if (id != null) {
      try {
        await drafts.delete(id);
      } catch (_) {}
    }
    if (!mounted) return;
    if (failedPhotos > 0) {
      showError(
        context,
        failedPhotos == 1
            ? 'Uma fotografia não foi enviada. Pode juntá-la em «Editar anúncio».'
            : '$failedPhotos fotografias não foram enviadas. Pode juntá-las em «Editar anúncio».',
      );
    }
    Navigator.pop(context, title);
  }

  @override
  Widget build(BuildContext context) {
    final chosenCategory = category;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar anúncio' : 'Adicionar aparelho'),
        actions: [
          if (!isEditing)
            TextButton(onPressed: saveDraft, child: const Text('Rascunho')),
        ],
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('1. Aparelho', style: AppText.title2),
            const SizedBox(height: 8),
            AppTextField(
              label: 'Marca (opcional)',
              controller: brandController,
              hint: 'Ex.: Sony',
              validator: (value) {
                if (value != null && value.trim().length > 40) {
                  return 'A marca tem no máximo 40 caracteres.';
                }
                return null;
              },
            ),
            AppTextField(
              label: 'Modelo',
              controller: nameController,
              hint: 'Ex.: PlayStation 5',
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Indique o modelo.';
                }
                if (value.trim().length > 60) {
                  return 'O modelo tem no máximo 60 caracteres.';
                }
                return null;
              },
            ),
            AppDropdown(
              label: 'Categoria',
              hint: 'Escolha uma categoria',
              value: category,
              options: widget.devices.categories,
              onChanged: (value) {
                setState(() => category = value);
              },
              validator: (value) =>
                  value == null ? 'Escolha uma categoria.' : null,
            ),
            const SizedBox(height: 8),
            const Text('2. Estado e descrição', style: AppText.title2),
            const SizedBox(height: 8),
            AppDropdown(
              label: 'Estado do aparelho',
              hint: 'Escolha uma opção',
              value: condition,
              options: withCurrent(deviceConditions, condition),
              onChanged: (value) {
                setState(() => condition = value);
              },
              validator: (value) =>
                  value == null ? 'Indique o estado do aparelho.' : null,
            ),
            AppTextField(
              label: 'Descrição (opcional)',
              controller: descriptionController,
              hint: 'Ex.: 2 comandos, 3 jogos, tudo em bom estado.',
              maxLines: 3,
            ),
            const Text('Fotografias', style: AppText.label),
            const SizedBox(height: 8),
            buildPhotos(),
            const Text('3. Preço por dia', style: AppText.title2),
            const SizedBox(height: 8),
            if (chosenCategory != null)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Preço sugerido: ${widget.devices.suggestedPrice(chosenCategory)} € / dia',
                      style: AppText.body,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      priceController.text =
                          '${widget.devices.suggestedPrice(chosenCategory)}';
                    },
                    child: const Text('Usar'),
                  ),
                ],
              ),
            AppTextField(
              label: 'Preço por dia (€)',
              controller: priceController,
              keyboardType: TextInputType.number,
              hint: 'Ex.: 15',
              validator: (value) {
                final price = int.tryParse(value == null ? '' : value.trim());
                if (price == null || price <= 0 || price > 9999) {
                  return 'Indique um preço válido (número inteiro, em euros).';
                }
                return null;
              },
            ),
            const Text('4. Local de levantamento', style: AppText.title2),
            const SizedBox(height: 8),
            const Text(
              'Os outros utilizadores só veem a zona aproximada. '
              'A morada exata só é partilhada depois de aceitar um pedido.',
              style: AppText.body,
            ),
            const SizedBox(height: 16),
            AppDropdown(
              label: 'Zona',
              hint: 'Escolha a zona',
              value: area,
              options: withCurrent(pickupAreas, area),
              onChanged: (value) {
                setState(() => area = value);
              },
              validator: (value) =>
                  value == null ? 'Escolha a zona de levantamento.' : null,
            ),
            if (!isEditing)
              const Text(
                'Pode tocar em «Rascunho» para guardar e acabar mais tarde.',
                style: AppText.caption,
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          PrimaryButton(
            label: isEditing ? 'Guardar alterações' : 'Publicar',
            loading: sending,
            onPressed: submit,
          ),
        ],
      ),
    );
  }
}
