class Hexagram {
  /// Returns the hexagram for the given index.
  static String fromIndex(int index) {
    // Ensure the index is between 1 and 64.
    assert(index >= 1 && index <= 64, 'Index must be between 1 and 64');
    // Get the Unicode code point for the first hexagram (U+4DC0).
    final baseCodePoint = '䷀'.runes.first;
    // Return the hexagram corresponding to the index (subtract 1 because index starts at 1).
    return String.fromCharCode(baseCodePoint + index - 1);
  }

  /// Returns the index of the hexagram.
  static int toIndex(String hexagram) {
    if (hexagram.isEmpty) return 0;
    // Ensure the hexagram is a valid hexagram.
    assert(hexagramNames.containsKey(hexagram), 'Invalid hexagram');
    // Return the index of the hexagram.
    return hexagramNames.keys.toList().indexOf(hexagram) + 1;
  }

  /// Map that associates each hexagram with its corresponding name.
  static const Map<String, String> hexagramNames = {
    '䷀': 'Force',
    '䷁': 'Field',
    '䷂': 'Sprouting',
    '䷃': 'Folly',
    '䷄': 'Waiting',
    '䷅': 'Conflict',
    '䷆': 'Leading',
    '䷇': 'Unity',
    '䷈': 'Taming',
    '䷉': 'Treading',
    '䷊': 'Peace',
    '䷋': 'Stagnation',
    '䷌': 'Fellowship',
    '䷍': 'Plenty',
    '䷎': 'Modesty',
    '䷏': 'Enthusiasm',
    '䷐': 'Following',
    '䷑': 'Decay',
    '䷒': 'Approach',
    '䷓': 'Contemplation',
    '䷔': 'Bite',
    '䷕': 'Grace',
    '䷖': 'Sever',
    '䷗': 'Return',
    '䷘': 'Innocence',
    '䷙': 'Restraint',
    '䷚': 'Nourish',
    '䷛': 'Excess',
    '䷜': 'Abyss',
    '䷝': 'Cling',
    '䷞': 'Influence',
    '䷟': 'Endure',
    '䷠': 'Retreat',
    '䷡': 'Power',
    '䷢': 'Progress',
    '䷣': 'Darken',
    '䷤': 'Family',
    '䷥': 'Oppose',
    '䷦': 'Obstruction',
    '䷧': 'Release',
    '䷨': 'Decrease',
    '䷩': 'Increase',
    '䷪': 'Breakthrough',
    '䷫': 'Encounter',
    '䷬': 'Gathering',
    '䷭': 'Rising',
    '䷮': 'Oppression',
    '䷯': 'Well',
    '䷰': 'Revolution',
    '䷱': 'Cauldron',
    '䷲': 'Arousing',
    '䷳': 'Stillness',
    '䷴': 'Growth',
    '䷵': 'Union',
    '䷶': 'Abundance',
    '䷷': 'Wander',
    '䷸': 'Gentle',
    '䷹': 'Joy',
    '䷺': 'Dispersion',
    '䷻': 'Limit',
    '䷼': 'Sincerity',
    '䷽': 'Exceed',
    '䷾': 'Completed',
    '䷿': 'Pending',
  };

  /// Returns the name of the hexagram.
  static String name(String hexagram) {
    return hexagramNames[hexagram] ?? 'Unknown';
  }
}
