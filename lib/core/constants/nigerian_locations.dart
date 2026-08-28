class NigerianLocations {
  static const Map<String, List<String>> statesAndLgas = {
    'FCT - Abuja': [
      'Abuja Municipal (AMAC)',
      'Bwari',
      'Gwagwalada',
      'Kuje',
      'Kwali',
      'Abaji',
    ],
    'Lagos': [
      'Ikeja',
      'Lekki / Eti-Osa',
      'Surulere',
      'Yaba / Lagos Mainland',
      'Victoria Island',
      'Ikoyi',
      'Alimosho',
      'Kosofe',
      'Ikorodu',
    ],
    'Kogi': [
      'Lokoja',
      'Okene',
      'Ajaokuta',
      'Kabba/Bunu',
      'Idah',
      'Ankpa',
    ],
    'Rivers': [
      'Port Harcourt',
      'Obio-Akpor',
      'Eleme',
      'Ikwerre',
      'Oyigbo',
    ],
    'Oyo': [
      'Ibadan North',
      'Ibadan South-West',
      'Ibadan North-East',
      'Oyo East',
      'Ogbomoso North',
    ],
    'Kaduna': [
      'Kaduna North',
      'Kaduna South',
      'Chikun',
      'Zaria',
    ],
  };

  static List<String> get states => statesAndLgas.keys.toList();

  static List<String> getLgas(String state) {
    return statesAndLgas[state] ?? [];
  }
}
