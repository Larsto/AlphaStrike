class Mech {
  String? id;
  String? unit;
  String? type;
  String? pointValue;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['unit'] = this.unit;
    data['type'] = this.type;
    data['pointValue'] = this.pointValue;
    data['size'] = this.size;
    data['mechVariant'] = this.mechVariant;
    data['tmm'] = this.tmm;
    data['movement'] = this.movement;
    data['jump'] = this.jump;
    data['role'] = this.role;
    data['skill'] = this.skill;
    data['damageShort'] = this.damageShort;
    data['damageMedium'] = this.damageMedium;
    data['damageLong'] = this.damageLong;
    data['overheatValue'] = this.overheatValue;
    data['heat'] = this.heat;
    data['armor'] = this.armor;
    data['armorDamage'] = this.armorDamage;
    data['structure'] = this.structure;
    data['structureDamage'] = this.structureDamage;
    data['engine'] = this.engine;
    data['fireControl'] = this.fireControl;
    data['mp'] = this.mp;
    data['weapons'] = this.weapons;
    data['specialAbilities'] = this.specialAbilities;
    data['image'] = this.image;
    return data;
  }
}
