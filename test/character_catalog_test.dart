import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:xxmi_manager/core/character_catalog.dart';

void main() {
  test('contains the current agents and both protagonists', () {
    expect(zzzCharacterFolders, hasLength(69));
    expect(zzzCharacterFolders, contains('Promeia'));
    expect(
      zzzCharacterFolders,
      containsAll([
        'Belle',
        'Wise',
        'Phoenix Reffaella',
        'Severian Lowell',
        'Sunbringer',
        'Robin',
        'Cecilia Lorei',
        'Hugie Hermond',
        'Kafka',
      ]),
    );
  });

  test('stores an attribute for every character folder', () {
    expect(zzzCharacterCatalog.keys.toSet(), zzzCharacterFolders.toSet());
    expect(zzzAvatarAssets.keys.toSet(), zzzCharacterFolders.toSet());
    for (final character in zzzCharacterFolders) {
      expect(zzzCharacterInfoFor(character), isNotNull, reason: character);
    }
  });

  test('resolves attributes case-insensitively', () {
    expect(zzzCharacterInfoFor('astra yao')?.attribute, ZzzAttribute.ether);
    expect(
      zzzCharacterInfoFor('Roxy Ifrita Pryce')?.attribute,
      ZzzAttribute.wind,
    );
  });

  test('stores the new agents and special Fire attribute correctly', () {
    expect(
      zzzCharacterInfoFor('Sunbringer')?.attribute,
      ZzzAttribute.genesisFlare,
    );
    expect(zzzCharacterInfoFor('Robin')?.attribute, ZzzAttribute.ether);
    expect(zzzCharacterInfoFor('Cecilia Lorei')?.attribute, ZzzAttribute.wind);
    expect(zzzCharacterInfoFor('Hugie Hermond')?.attribute, ZzzAttribute.ice);
    expect(zzzCharacterInfoFor('Kafka')?.attribute, ZzzAttribute.electric);
    expect(zzzCharacterInfoFor('Lucy')?.attribute, ZzzAttribute.fire);
  });

  test('every extra outfit has a local portrait', () {
    final allSkins = <String>{};
    for (final entry in zzzSkinFolders.entries) {
      for (final outfit in entry.value) {
        allSkins.add('${entry.key} - $outfit');
      }
    }
    expect(allSkins, hasLength(34));
    expect(zzzSkinAvatarAssets.keys.toSet(), allSkins);
    final manifest = File('pubspec.yaml').readAsStringSync();
    for (final asset in [
      ...zzzSkinAvatarAssets.values,
      ...zzzAvatarAssets.values,
    ]) {
      expect(
        manifest,
        contains('    - ${asset.substring(0, asset.lastIndexOf('/') + 1)}'),
        reason: asset,
      );
    }
    for (final asset in zzzSkinAvatarAssets.values) {
      expect(File(asset).existsSync(), isTrue, reason: asset);
    }
    for (final asset in zzzAvatarAssets.values) {
      expect(File(asset).existsSync(), isTrue, reason: asset);
    }
  });
}
