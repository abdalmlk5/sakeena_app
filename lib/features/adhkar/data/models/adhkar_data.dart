import 'package:sakeena_app/features/adhkar/domain/entities/dhikr.dart';

class AdhkarData {
  static const List<Dhikr> morningAdhkar = [
    Dhikr(
      text:
          "أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لاَ إِلَهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ",
      count: 1,
    ),
    Dhikr(text: "سُبْحَانَ اللهِ وَبِحَمْدِهِ", count: 100),
  ];

  static const List<Dhikr> eveningAdhkar = [
    Dhikr(
      text:
          "أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لاَ إِلَهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ",
      count: 1,
    ),
  ];

  static const List<Dhikr> prayerAdhkar = [
    Dhikr(text: "أستغفر الله", count: 3),
    Dhikr(
      text: "اللهم أنت السلام ومنك السلام، تباركت يا ذا الجلال والإكرام",
      count: 1,
    ),
    Dhikr(text: "سُبْحَانَ اللهِ", count: 33),
    Dhikr(text: "الْحَمْدُ لِلَّهِ", count: 33),
    Dhikr(text: "اللهُ أَكْبَرُ", count: 33),
  ];
}
