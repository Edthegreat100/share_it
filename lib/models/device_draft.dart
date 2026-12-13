/// Um anúncio ainda por publicar, guardado no telemóvel (tabela `rascunhos`).
/// Os campos podem estar incompletos: só são validados ao publicar.
class DeviceDraft {
  final int? id;
  final String userId;
  final String brand;
  final String model;
  final String? category;
  final String? condition;
  final String description;
  final String price;
  final String? area;
  final DateTime updatedAt;

  const DeviceDraft({
    this.id,
    required this.userId,
    required this.brand,
    required this.model,
    required this.category,
    required this.condition,
    required this.description,
    required this.price,
    required this.area,
    required this.updatedAt,
  });

  factory DeviceDraft.fromMap(Map<String, Object?> mapa) {
    return DeviceDraft(
      id: mapa['id'] as int,
      userId: mapa['utilizador_id'] as String,
      brand: mapa['marca'] as String,
      model: mapa['modelo'] as String,
      category: mapa['categoria'] as String?,
      condition: mapa['estado'] as String?,
      description: mapa['descricao'] as String,
      price: mapa['preco_dia'] as String,
      area: mapa['zona'] as String?,
      updatedAt: DateTime.parse(mapa['atualizado_em'] as String),
    );
  }

  /// O id fica de fora: é o SQLite que o gera ao inserir.
  Map<String, Object?> toMap() {
    return {
      'utilizador_id': userId,
      'marca': brand,
      'modelo': model,
      'categoria': category,
      'estado': condition,
      'descricao': description,
      'preco_dia': price,
      'zona': area,
      'atualizado_em': updatedAt.toIso8601String(),
    };
  }

  String get title {
    if (model.isEmpty) return 'Rascunho sem modelo';
    return brand.isEmpty ? model : '$brand $model';
  }

  String get updatedLabel {
    final d = updatedAt;
    final minutes = d.minute.toString().padLeft(2, '0');
    return 'Guardado a ${d.day}/${d.month} às ${d.hour}:$minutes';
  }
}
