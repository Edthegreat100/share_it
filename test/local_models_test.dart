import 'package:flutter_test/flutter_test.dart';
import 'package:share_it/models/device_draft.dart';
import 'package:share_it/models/device_listing.dart';
import 'package:share_it/models/favorite_device.dart';

void main() {
  test('Favorito: toMap e fromMap devolvem os mesmos dados', () {
    const device = DeviceListing(
      id: '7',
      name: 'Sony PlayStation 5',
      category: 'Consola',
      ownerId: '2',
      ownerName: 'Ana',
      pricePerDay: 15,
      distanceKm: 1.2,
      area: 'Alvalade',
      condition: 'Bom estado',
      description: 'Dois comandos.',
    );
    final favorite = FavoriteDevice.fromDevice('3', device);
    final copy = FavoriteDevice.fromMap(favorite.toMap());

    expect(copy.deviceId, '7');
    expect(copy.userId, '3');
    expect(copy.name, 'Sony PlayStation 5');
    expect(copy.priceLabel, '15 € / dia');
  });

  test('Rascunho: o id fica de fora do toMap e o título usa a marca', () {
    final draft = DeviceDraft(
      id: 4,
      userId: '2',
      brand: 'Canon',
      model: 'EOS 250D',
      category: null,
      condition: null,
      description: '',
      price: '',
      area: null,
      updatedAt: DateTime(2026, 12, 3, 9, 5),
    );
    final map = draft.toMap();

    expect(map.containsKey('id'), isFalse);
    expect(draft.title, 'Canon EOS 250D');
    expect(draft.updatedLabel, 'Guardado a 3/12 às 9:05');

    final copy = DeviceDraft.fromMap({...map, 'id': 4});
    expect(copy.id, 4);
    expect(copy.category, isNull);
  });
}
