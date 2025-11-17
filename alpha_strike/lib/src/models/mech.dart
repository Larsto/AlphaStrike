import 'package:freezed_annotation/freezed_annotation.dart';

part 'mech.freezed.dart';
part 'mech.g.dart';

@freezed
class Mech with _$Mech {
  const factory Mech({
    String? id,
    String? unit,
    String? type,
    String? pointValue,
    String? basePoints,
    String? size,
    String? mechVariant,
    String? tmm,
    String? movement,
    String? jump,
    String? role,
    String? skill,
    String? damageShort,
    String? damageMedium,
    String? damageLong,
    String? overheatValue,
    String? heat,
    String? armor,
    String? armorDamage,
    String? structure,
    String? structureDamage,
    String? engine,
    String? fireControl,
    String? mp,
    String? weapons,
    String? specialAbilities,
    String? image,
  }) = _Mech;

  factory Mech.fromJson(Map<String, dynamic> json) => _$MechFromJson(json);
}
