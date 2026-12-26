class DuaModel {
  const DuaModel({
    required this.title,
    required this.arabic,
    required this.meaning,
    required this.source,
  });

  final String title;
  final String arabic;
  final String meaning;
  final String source;
}

const List<DuaModel> duas = [
  DuaModel(
    title: 'Before Eating',
    arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
    meaning: 'In the name of Allah, the Most Gracious, the Most Merciful. ',
    source: 'Sahi al-Bukhari',
  ),
  DuaModel(
    title: 'Before Sleeping',
    arabic: 'اللَّهُمَّ بِاسْمِكَ أَمُوتُ وَأَحْيَا',
    meaning: 'O Allah, in Your name I die and I live.',
    source: 'Sahi al-Bukhari',
  ),
  DuaModel(
    title: 'After Waking Up',
    arabic: 'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    meaning: 'All praise is for Allah, who gave us life after He caused us to die, and to Him is the return. ',
    source: 'Sahi al-Bukhari',
  ),
  DuaModel(
    title: 'For Knowledge',
    arabic: 'رَّبِّ زِدْنِي عِلْمًا',
    meaning: 'My ALLAH, increase me in knowledge. ',
    source: 'Quran 20, 114',
  ),
];
