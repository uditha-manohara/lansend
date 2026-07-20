import 'dart:math';

const _callsigns = [
  'Aro',
  'Cira',
  'Elio',
  'Ilya',
  'Kiro',
  'Kova',
  'Luma',
  'Miro',
  'Niva',
  'Nori',
  'Orin',
  'Runa',
  'Sora',
  'Tavi',
  'Vela',
  'Yuna',
  'Zuri',
];

const _legacyAdjectives = {
  'Adorable',
  'Beautiful',
  'Big',
  'Bright',
  'Clean',
  'Clever',
  'Cool',
  'Cute',
  'Cunning',
  'Determined',
  'Energetic',
  'Efficient',
  'Fantastic',
  'Fast',
  'Fine',
  'Fresh',
  'Good',
  'Gorgeous',
  'Great',
  'Handsome',
  'Hot',
  'Kind',
  'Lovely',
  'Mystic',
  'Neat',
  'Nice',
  'Patient',
  'Pretty',
  'Powerful',
  'Rich',
  'Secret',
  'Smart',
  'Solid',
  'Special',
  'Strategic',
  'Strong',
  'Tidy',
  'Wise',
};

const _legacyFruits = {
  'Apple',
  'Avocado',
  'Banana',
  'Blackberry',
  'Blueberry',
  'Broccoli',
  'Carrot',
  'Cherry',
  'Coconut',
  'Grape',
  'Lemon',
  'Lettuce',
  'Mango',
  'Melon',
  'Mushroom',
  'Onion',
  'Orange',
  'Papaya',
  'Peach',
  'Pear',
  'Pineapple',
  'Potato',
  'Pumpkin',
  'Raspberry',
  'Strawberry',
  'Tomato',
};

/// Generates a short LANSend callsign instead of the inherited adjective and
/// fruit naming scheme.
String generateRandomAlias() {
  final random = Random.secure();
  final name = _callsigns[random.nextInt(_callsigns.length)];
  final number = 100 + random.nextInt(900);
  return '$name $number';
}

bool isLegacyGeneratedAlias(String? alias) {
  if (alias == null) return false;
  final parts = alias.split(' ');
  return parts.length == 2 && _legacyAdjectives.contains(parts.first) && _legacyFruits.contains(parts.last);
}
