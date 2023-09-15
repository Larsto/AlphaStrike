class Mech {
  String? id;
  String? unit;
  String? type;
  String? pointValue;
  String? basePoints;
  String? size;
  String? mechVariant;
  String? tmm;
  String? movement;
  String? jump;
  String? role;
  String? skill;
  String? damageShort;
  String? damageMedium;
  String? damageLong;
  String? overheatValue;
  String? heat;
  String? armor;
  String? armorDamage;
  String? structure;
  String? structureDamage;
  String? engine;
  String? fireControl;
  String? mp;
  String? weapons;
  String? specialAbilities;
  String? image;

  Mech(
      {this.id,
      this.unit,
      this.type,
      this.pointValue,
      this.basePoints,
      this.size,
      this.mechVariant,
      this.tmm,
      this.movement,
      this.jump,
      this.role,
      this.skill,
      this.damageShort,
      this.damageMedium,
      this.damageLong,
      this.overheatValue,
      this.heat,
      this.armor,
      this.armorDamage,
      this.structure,
      this.structureDamage,
      this.engine,
      this.fireControl,
      this.mp,
      this.weapons,
      this.specialAbilities,
      this.image});

  Mech.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    unit = json['unit'];
    type = json['type'];
    pointValue = json['pointValue'];
    basePoints = json['basePoints'];
    size = json['size'];
    mechVariant = json['mechVariant'];
    tmm = json['tmm'];
    movement = json['movement'];
    jump = json['jump'];
    role = json['role'];
    skill = json['skill'];
    damageShort = json['damageShort'];
    damageMedium = json['damageMedium'];
    damageLong = json['damageLong'];
    overheatValue = json['overheatValue'];
    heat = json['heat'];
    armor = json['armor'];
    armorDamage = json['armorDamage'];
    structure = json['structure'];
    structureDamage = json['structureDamage'];
    engine = json['engine'];
    fireControl = json['fireControl'];
    mp = json['mp'];
    weapons = json['weapons'];
    specialAbilities = json['specialAbilities'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['unit'] = unit;
    data['type'] = type;
    data['pointValue'] = pointValue;
    data['basePoints'] = basePoints;
    data['size'] = size;
    data['mechVariant'] = mechVariant;
    data['tmm'] = tmm;
    data['movement'] = movement;
    data['jump'] = jump;
    data['role'] = role;
    data['skill'] = skill;
    data['damageShort'] = damageShort;
    data['damageMedium'] = damageMedium;
    data['damageLong'] = damageLong;
    data['overheatValue'] = overheatValue;
    data['heat'] = heat;
    data['armor'] = armor;
    data['armorDamage'] = armorDamage;
    data['structure'] = structure;
    data['structureDamage'] = structureDamage;
    data['engine'] = engine;
    data['fireControl'] = fireControl;
    data['mp'] = mp;
    data['weapons'] = weapons;
    data['specialAbilities'] = specialAbilities;
    data['image'] = image;
    return data;
  }
}
