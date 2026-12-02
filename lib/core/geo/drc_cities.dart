/// Villes de la RDC (D-74). Même liste et même rattachement que le serveur
/// (`public.cities`, `private.normalize_city`) : « Kin », « kinshasa » →
/// « Kinshasa ». Une ville hors liste reste acceptée telle quelle.
library;

const drcCities = <String>[
  'Kinshasa', 'Lubumbashi', 'Mbuji-Mayi', 'Kananga', 'Kisangani', 'Goma', //
  'Bukavu', 'Kolwezi', 'Likasi', 'Matadi', 'Boma', 'Muanda', 'Mbandaka',
  'Kikwit', 'Bandundu', 'Tshikapa', 'Uvira', 'Butembo', 'Beni', 'Bunia',
  'Kalemie', 'Kindu', 'Kamina', 'Mwene-Ditu', 'Kabinda', 'Lusambo', 'Isiro',
  'Buta', 'Gbadolite', 'Gemena', 'Zongo', 'Lisala', 'Boende', 'Inongo',
  'Kenge', 'Kipushi',
];

const _aliases = <String, String>{
  'kin': 'Kinshasa',
  'kinlabelle': 'Kinshasa',
  'kinsasa': 'Kinshasa',
  'lushi': 'Lubumbashi',
  'lubum': 'Lubumbashi',
  'lubumbachi': 'Lubumbashi',
  'mbujimai': 'Mbuji-Mayi',
  'mwenditu': 'Mwene-Ditu',
  'moanda': 'Muanda',
  'kisanga': 'Kisangani',
  // Communes rattachées à leur ville (D-76), comme côté serveur.
  'bandalungwa': 'Kinshasa',
  'barumbu': 'Kinshasa',
  'bumbu': 'Kinshasa',
  'gombe': 'Kinshasa',
  'kalamu': 'Kinshasa',
  'kasavubu': 'Kinshasa',
  'kimbanseke': 'Kinshasa',
  'kintambo': 'Kinshasa',
  'kisenso': 'Kinshasa',
  'lemba': 'Kinshasa',
  'limete': 'Kinshasa',
  'lingwala': 'Kinshasa',
  'makala': 'Kinshasa',
  'maluku': 'Kinshasa',
  'masina': 'Kinshasa',
  'matete': 'Kinshasa',
  'montngafula': 'Kinshasa',
  'ndjili': 'Kinshasa',
  'ngaba': 'Kinshasa',
  'ngaliema': 'Kinshasa',
  'ngiringiri': 'Kinshasa',
  'nsele': 'Kinshasa',
  'selembao': 'Kinshasa',
  'bandal': 'Kinshasa',
  'binza': 'Kinshasa',
  'kingabwa': 'Kinshasa',
  'kampemba': 'Lubumbashi',
  'katuba': 'Lubumbashi',
  'kenya': 'Lubumbashi',
  'kamalondo': 'Lubumbashi',
  'rwashi': 'Lubumbashi',
  'ruashi': 'Lubumbashi',
  'anexe': 'Lubumbashi',
  'karisimbi': 'Goma',
  'ibanda': 'Bukavu',
  'kadutu': 'Bukavu',
  'bagira': 'Bukavu',
  'makiso': 'Kisangani',
  'mangobo': 'Kisangani',
  'kabondo': 'Kisangani',
  'lubunga': 'Kisangani',
  'bipemba': 'Mbuji-Mayi',
  'dibindi': 'Mbuji-Mayi',
  'diulu': 'Mbuji-Mayi',
  'kanshi': 'Mbuji-Mayi',
  'muya': 'Mbuji-Mayi',
  'katoka': 'Kananga',
  'lukonga': 'Kananga',
  'ndesha': 'Kananga',
  'nganza': 'Kananga',
  'mvuzi': 'Matadi',
  'nzanza': 'Matadi',
  'dilala': 'Kolwezi',
  'manika': 'Kolwezi',
};

const _accents = {
  'à': 'a', 'â': 'a', 'ä': 'a', 'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', //
  'î': 'i', 'ï': 'i', 'ô': 'o', 'ö': 'o', 'ù': 'u', 'û': 'u', 'ü': 'u',
  'ç': 'c',
};

/// Clé de comparaison : minuscules, sans accents ni espaces ni tirets,
/// lettres doublées réduites (comme `private.fold` côté serveur).
String cityKey(String city) {
  final lower = city.toLowerCase().split('').map((c) => _accents[c] ?? c);
  final letters = lower
      .join()
      .replaceAll('ph', 'f')
      .replaceAll(RegExp('[^a-z]'), '');
  return letters.replaceAllMapped(RegExp(r'(.)\1+'), (m) => m[1]!);
}

final _byKey = {for (final c in drcCities) cityKey(c): c};

/// Forme officielle d'une ville, ou le texte saisi (espaces nettoyés).
String normalizeCity(String city) {
  final key = cityKey(city);
  return _byKey[key] ??
      _aliases[key] ??
      city.trim().replaceAll(RegExp(r'\s+'), ' ');
}

/// Même ville ? (« kin » et « Kinshasa » : oui).
bool sameCity(String? a, String? b) =>
    a != null &&
    b != null &&
    a.trim().isNotEmpty &&
    normalizeCity(a) == normalizeCity(b);

/// Suggestions pendant la saisie (début du nom, puis contenu).
List<String> citySuggestions(String input) {
  final key = cityKey(input);
  if (key.isEmpty) return drcCities;
  final alias = _aliases[key];
  final starts = [
    for (final c in drcCities)
      if (cityKey(c).startsWith(key) || c == alias) c,
  ];
  final contains = [
    for (final c in drcCities)
      if (!starts.contains(c) && cityKey(c).contains(key)) c,
  ];
  return [...starts, ...contains];
}
