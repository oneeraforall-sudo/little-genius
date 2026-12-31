import 'content.dart';

class BilingualCard {
  const BilingualCard({
    required this.english,
    required this.hindi,
    required this.emoji,
    required this.englishSound,
    required this.hindiSound,
    required this.romanHindi,
  });

  final String english;
  final String hindi;
  final String emoji;
  final String englishSound;
  final String hindiSound;
  final String romanHindi;
}

const _earlyCards = [
  BilingualCard(english: 'Mumma', hindi: 'मम्मा', emoji: '👩', englishSound: 'M says mmm, Mumma.', hindiSound: 'म से मम्मा', romanHindi: 'Ma se Mumma'),
  BilingualCard(english: 'Papa', hindi: 'पापा', emoji: '👨', englishSound: 'P says puh, Papa.', hindiSound: 'प से पापा', romanHindi: 'Pa se Papa'),
  BilingualCard(english: 'Ball', hindi: 'गेंद', emoji: '⚽', englishSound: 'B says buh, ball.', hindiSound: 'ग से गेंद', romanHindi: 'Ga se gend'),
  BilingualCard(english: 'Water', hindi: 'पानी', emoji: '💧', englishSound: 'W says wuh, water.', hindiSound: 'प से पानी', romanHindi: 'Pa se paani'),
  BilingualCard(english: 'Apple', hindi: 'सेब', emoji: '🍎', englishSound: 'A says ah, apple.', hindiSound: 'स से सेब', romanHindi: 'Sa se seb'),
  BilingualCard(english: 'Dog', hindi: 'कुत्ता', emoji: '🐶', englishSound: 'D says duh, dog.', hindiSound: 'क से कुत्ता', romanHindi: 'Ka se kutta'),
  BilingualCard(english: 'Cat', hindi: 'बिल्ली', emoji: '🐱', englishSound: 'C says kuh, cat.', hindiSound: 'ब से बिल्ली', romanHindi: 'Ba se billi'),
  BilingualCard(english: 'Sun', hindi: 'सूरज', emoji: '☀️', englishSound: 'S says sss, sun.', hindiSound: 'स से सूरज', romanHindi: 'Sa se sooraj'),
  BilingualCard(english: 'Book', hindi: 'किताब', emoji: '📘', englishSound: 'B says buh, book.', hindiSound: 'क से किताब', romanHindi: 'Ka se kitaab'),
  BilingualCard(english: 'Mango', hindi: 'आम', emoji: '🥭', englishSound: 'M says mmm, mango.', hindiSound: 'आ से आम', romanHindi: 'Aa se aam'),
  BilingualCard(english: 'Moon', hindi: 'चाँद', emoji: '🌙', englishSound: 'M says mmm, moon.', hindiSound: 'च से चाँद', romanHindi: 'Cha se chaand'),
  BilingualCard(english: 'Tree', hindi: 'पेड़', emoji: '🌳', englishSound: 'T says tuh, tree.', hindiSound: 'प से पेड़', romanHindi: 'Pa se ped'),
];

const _phonicsCards = [
  BilingualCard(english: 'Ant', hindi: 'चींटी', emoji: '🐜', englishSound: 'A says ah, ant.', hindiSound: 'च से चींटी', romanHindi: 'Cha se cheenti'),
  BilingualCard(english: 'Boat', hindi: 'नाव', emoji: '⛵', englishSound: 'B says buh, boat.', hindiSound: 'न से नाव', romanHindi: 'Na se naav'),
  BilingualCard(english: 'Cup', hindi: 'कप', emoji: '🥤', englishSound: 'C says kuh, cup.', hindiSound: 'क से कप', romanHindi: 'Ka se cup'),
  BilingualCard(english: 'Drum', hindi: 'ढोल', emoji: '🥁', englishSound: 'D says duh, drum.', hindiSound: 'ढ से ढोल', romanHindi: 'Dha se dhol'),
  BilingualCard(english: 'Egg', hindi: 'अंडा', emoji: '🥚', englishSound: 'E says eh, egg.', hindiSound: 'अ से अंडा', romanHindi: 'A se anda'),
  BilingualCard(english: 'Fish', hindi: 'मछली', emoji: '🐟', englishSound: 'F says fff, fish.', hindiSound: 'म से मछली', romanHindi: 'Ma se machhli'),
  BilingualCard(english: 'Grapes', hindi: 'अंगूर', emoji: '🍇', englishSound: 'G says guh, grapes.', hindiSound: 'अ से अंगूर', romanHindi: 'A se angoor'),
  BilingualCard(english: 'Hat', hindi: 'टोपी', emoji: '🎩', englishSound: 'H says huh, hat.', hindiSound: 'ट से टोपी', romanHindi: 'Ta se topi'),
  BilingualCard(english: 'Ink', hindi: 'स्याही', emoji: '🖋️', englishSound: 'I says ih, ink.', hindiSound: 'स से स्याही', romanHindi: 'Sa se syaahi'),
  BilingualCard(english: 'Jam', hindi: 'जैम', emoji: '🍓', englishSound: 'J says juh, jam.', hindiSound: 'ज से जैम', romanHindi: 'Ja se jam'),
  BilingualCard(english: 'Kite', hindi: 'पतंग', emoji: '🪁', englishSound: 'K says kuh, kite.', hindiSound: 'प से पतंग', romanHindi: 'Pa se patang'),
  BilingualCard(english: 'Leaf', hindi: 'पत्ता', emoji: '🍃', englishSound: 'L says lll, leaf.', hindiSound: 'प से पत्ता', romanHindi: 'Pa se patta'),
];

final flashcardsByAge = <String, List<BilingualCard>>{
  '2-3': _earlyCards,
  '3-4': [..._earlyCards.skip(2), ..._phonicsCards.take(5)],
  '4-5': _phonicsCards,
  '5-6': [..._phonicsCards.skip(3), ..._earlyCards.take(6)],
};

class TraceCharacter {
  const TraceCharacter(this.symbol, this.example, this.exampleHindi, this.sound, this.romanHindi);

  final String symbol;
  final String example;
  final String exampleHindi;
  final String sound;
  final String romanHindi;
}

const englishTrace = [
  TraceCharacter('A', 'Apple', 'सेब', 'A says ah, apple.', 'A se apple'),
  TraceCharacter('B', 'Ball', 'गेंद', 'B says buh, ball.', 'Ba se ball'),
  TraceCharacter('C', 'Cat', 'बिल्ली', 'C says kuh, cat.', 'Ca se cat'),
  TraceCharacter('D', 'Dog', 'कुत्ता', 'D says duh, dog.', 'Da se dog'),
  TraceCharacter('E', 'Egg', 'अंडा', 'E says eh, egg.', 'E se egg'),
  TraceCharacter('F', 'Fish', 'मछली', 'F says fff, fish.', 'Fa se fish'),
  TraceCharacter('G', 'Grapes', 'अंगूर', 'G says guh, grapes.', 'Ga se grapes'),
  TraceCharacter('H', 'Hat', 'टोपी', 'H says huh, hat.', 'Ha se hat'),
  TraceCharacter('I', 'Ink', 'स्याही', 'I says ih, ink.', 'I se ink'),
  TraceCharacter('J', 'Jam', 'जैम', 'J says juh, jam.', 'Ja se jam'),
  TraceCharacter('K', 'Kite', 'पतंग', 'K says kuh, kite.', 'Ka se kite'),
  TraceCharacter('L', 'Leaf', 'पत्ता', 'L says lll, leaf.', 'La se leaf'),
  TraceCharacter('M', 'Moon', 'चाँद', 'M says mmm, moon.', 'Ma se moon'),
  TraceCharacter('N', 'Nest', 'घोंसला', 'N says nnn, nest.', 'Na se nest'),
  TraceCharacter('O', 'Owl', 'उल्लू', 'O says oh, owl.', 'O se owl'),
  TraceCharacter('P', 'Panda', 'पांडा', 'P says puh, panda.', 'Pa se panda'),
  TraceCharacter('Q', 'Queen', 'रानी', 'Q says kwuh, queen.', 'Qua se queen'),
  TraceCharacter('R', 'Rabbit', 'खरगोश', 'R says rrr, rabbit.', 'Ra se rabbit'),
  TraceCharacter('S', 'Sun', 'सूरज', 'S says sss, sun.', 'Sa se sun'),
  TraceCharacter('T', 'Tree', 'पेड़', 'T says tuh, tree.', 'Ta se tree'),
  TraceCharacter('U', 'Umbrella', 'छाता', 'U says uh, umbrella.', 'U se umbrella'),
  TraceCharacter('V', 'Van', 'वैन', 'V says vvv, van.', 'Va se van'),
  TraceCharacter('W', 'Whale', 'व्हेल', 'W says wuh, whale.', 'Wa se whale'),
  TraceCharacter('X', 'Xylophone', 'ज़ाइलोफोन', 'X is for xylophone.', 'X se xylophone'),
  TraceCharacter('Y', 'Yo-yo', 'यो-यो', 'Y says yuh, yo-yo.', 'Ya se yo-yo'),
  TraceCharacter('Z', 'Zebra', 'ज़ेब्रा', 'Z says zzz, zebra.', 'Za se zebra'),
];

const hindiVowels = [
  TraceCharacter('अ', 'अनार', 'pomegranate', 'अ से अनार।', 'A se anaar'),
  TraceCharacter('आ', 'आम', 'mango', 'आ से आम।', 'Aa se aam'),
  TraceCharacter('इ', 'इमली', 'tamarind', 'इ से इमली।', 'I se imli'),
  TraceCharacter('ई', 'ईख', 'sugarcane', 'ई से ईख।', 'Ee se eekh'),
  TraceCharacter('उ', 'उल्लू', 'owl', 'उ से उल्लू।', 'U se ullu'),
  TraceCharacter('ऊ', 'ऊन', 'wool', 'ऊ से ऊन।', 'Oo se oon'),
  TraceCharacter('ऋ', 'ऋषि', 'sage', 'ऋ से ऋषि।', 'Ri se rishi'),
  TraceCharacter('ए', 'एक', 'one', 'ए से एक।', 'E se ek'),
  TraceCharacter('ऐ', 'ऐनक', 'glasses', 'ऐ से ऐनक।', 'Ai se ainak'),
  TraceCharacter('ओ', 'ओखली', 'mortar', 'ओ से ओखली।', 'O se okhli'),
  TraceCharacter('औ', 'औरत', 'woman', 'औ से औरत।', 'Au se aurat'),
  TraceCharacter('अं', 'अंगूर', 'grapes', 'अं से अंगूर।', 'An se angoor'),
  TraceCharacter('अः', 'दुःख', 'sadness', 'अः की आवाज़ सुनो।', 'Ah ki awaaz suno'),
];

const hindiConsonants = [
  TraceCharacter('क', 'कबूतर', 'pigeon', 'क से कबूतर।', 'Ka se kabootar'),
  TraceCharacter('ख', 'खरगोश', 'rabbit', 'ख से खरगोश।', 'Kha se khargosh'),
  TraceCharacter('ग', 'गमला', 'flower pot', 'ग से गमला।', 'Ga se gamla'),
  TraceCharacter('घ', 'घर', 'house', 'घ से घर।', 'Gha se ghar'),
  TraceCharacter('ङ', 'अंग', 'part', 'ङ की ध्वनि सुनो।', 'Nga ki dhwani suno'),
  TraceCharacter('च', 'चम्मच', 'spoon', 'च से चम्मच।', 'Cha se chammach'),
  TraceCharacter('छ', 'छाता', 'umbrella', 'छ से छाता।', 'Chha se chhaata'),
  TraceCharacter('ज', 'जहाज़', 'ship', 'ज से जहाज़।', 'Ja se jahaaz'),
  TraceCharacter('झ', 'झंडा', 'flag', 'झ से झंडा।', 'Jha se jhanda'),
  TraceCharacter('ञ', 'पंच', 'five', 'ञ की ध्वनि सुनो।', 'Nya ki dhwani suno'),
  TraceCharacter('ट', 'टमाटर', 'tomato', 'ट से टमाटर।', 'Ta se tamatar'),
  TraceCharacter('ठ', 'ठेला', 'cart', 'ठ से ठेला।', 'Tha se thela'),
  TraceCharacter('ड', 'डमरू', 'drum', 'ड से डमरू।', 'Da se damru'),
  TraceCharacter('ढ', 'ढोल', 'drum', 'ढ से ढोल।', 'Dha se dhol'),
  TraceCharacter('ण', 'गणेश', 'Ganesh', 'ण की ध्वनि सुनो।', 'Na ki dhwani suno'),
  TraceCharacter('त', 'तरबूज', 'watermelon', 'त से तरबूज।', 'Ta se tarbooj'),
  TraceCharacter('थ', 'थाली', 'plate', 'थ से थाली।', 'Tha se thaali'),
  TraceCharacter('द', 'दवात', 'inkpot', 'द से दवात।', 'Da se dawaat'),
  TraceCharacter('ध', 'धनुष', 'bow', 'ध से धनुष।', 'Dha se dhanush'),
  TraceCharacter('न', 'नल', 'tap', 'न से नल।', 'Na se nal'),
  TraceCharacter('प', 'पतंग', 'kite', 'प से पतंग।', 'Pa se patang'),
  TraceCharacter('फ', 'फल', 'fruit', 'फ से फल।', 'Pha se phal'),
  TraceCharacter('ब', 'बतख', 'duck', 'ब से बतख।', 'Ba se batakh'),
  TraceCharacter('भ', 'भालू', 'bear', 'भ से भालू।', 'Bha se bhalu'),
  TraceCharacter('म', 'मछली', 'fish', 'म से मछली।', 'Ma se machhli'),
  TraceCharacter('य', 'यज्ञ', 'ceremony', 'य से यज्ञ।', 'Ya se yagya'),
  TraceCharacter('र', 'रथ', 'chariot', 'र से रथ।', 'Ra se rath'),
  TraceCharacter('ल', 'लड्डू', 'sweet', 'ल से लड्डू।', 'La se laddu'),
  TraceCharacter('व', 'वन', 'forest', 'व से वन।', 'Va se van'),
  TraceCharacter('श', 'शेर', 'lion', 'श से शेर।', 'Sha se sher'),
  TraceCharacter('ष', 'षट्कोण', 'hexagon', 'ष से षट्कोण।', 'Sha se shatkon'),
  TraceCharacter('स', 'सूरज', 'sun', 'स से सूरज।', 'Sa se sooraj'),
  TraceCharacter('ह', 'हाथी', 'elephant', 'ह से हाथी।', 'Ha se haathi'),
  TraceCharacter('क्ष', 'क्षमा', 'forgiveness', 'क्ष से क्षमा।', 'Ksha se kshama'),
  TraceCharacter('त्र', 'त्रिशूल', 'trident', 'त्र से त्रिशूल।', 'Tra se trishul'),
  TraceCharacter('ज्ञ', 'ज्ञान', 'knowledge', 'ज्ञ से ज्ञान।', 'Gya se gyaan'),
];

List<TraceCharacter> tracingForAge(String age) => switch (age) {
      '2-3' => englishTrace.take(12).toList(),
      '3-4' => englishTrace.skip(12).toList(),
      '4-5' => hindiVowels,
      _ => hindiConsonants,
    };

class WordPuzzle {
  const WordPuzzle(this.word, this.hint, this.emoji);

  final String word;
  final String hint;
  final String emoji;
}

final wordPuzzlesByAge = <String, List<WordPuzzle>>{
  '2-3': [
    const WordPuzzle('CAT', 'A soft pet says meow.', '🐱'),
    const WordPuzzle('SUN', 'It shines in the daytime sky.', '☀️'),
    const WordPuzzle('DOG', 'A friendly pet says woof.', '🐶'),
    const WordPuzzle('HAT', 'You can wear it on your head.', '🎩'),
    const WordPuzzle('CUP', 'A grown-up may pour water into it.', '🥤'),
    const WordPuzzle('BED', 'A cozy place to rest.', '🛏️'),
    const WordPuzzle('BEE', 'A little insect visits flowers.', '🐝'),
    const WordPuzzle('CAR', 'It rolls along a road.', '🚗'),
    const WordPuzzle('PIG', 'A pink farm friend says oink.', '🐷'),
    const WordPuzzle('BUS', 'A big vehicle carries people.', '🚌'),
  ],
  '3-4': [
    const WordPuzzle('FISH', 'It swims in water.', '🐟'),
    const WordPuzzle('MOON', 'It glows in the night sky.', '🌙'),
    const WordPuzzle('DUCK', 'It quacks and paddles.', '🦆'),
    const WordPuzzle('TREE', 'A tall plant with branches.', '🌳'),
    const WordPuzzle('BOOK', 'You can read its pages.', '📘'),
    const WordPuzzle('STAR', 'A twinkly dot in the night sky.', '⭐'),
    const WordPuzzle('CAKE', 'A treat for a celebration.', '🎂'),
    const WordPuzzle('BIRD', 'It has feathers and wings.', '🐦'),
    const WordPuzzle('BALL', 'It bounces or rolls.', '⚽'),
    const WordPuzzle('FROG', 'A green friend can hop.', '🐸'),
  ],
  '4-5': [
    const WordPuzzle('APPLE', 'A crunchy fruit.', '🍎'),
    const WordPuzzle('PLANT', 'A growing green friend.', '🪴'),
    const WordPuzzle('CLOUD', 'A fluffy shape in the sky.', '☁️'),
    const WordPuzzle('SNAKE', 'A long animal that slithers.', '🐍'),
    const WordPuzzle('HOUSE', 'A place where a family lives.', '🏠'),
    const WordPuzzle('GRAPE', 'A small round fruit.', '🍇'),
    const WordPuzzle('TRAIN', 'It travels on tracks.', '🚂'),
    const WordPuzzle('SHEEP', 'A farm friend with wool.', '🐑'),
    const WordPuzzle('WATER', 'A drink that helps us grow.', '💧'),
    const WordPuzzle('HAPPY', 'A feeling when you smile.', '😊'),
  ],
  '5-6': [
    const WordPuzzle('RABBIT', 'A hopping animal with long ears.', '🐰'),
    const WordPuzzle('ORANGE', 'A juicy fruit and a bright color.', '🍊'),
    const WordPuzzle('GARDEN', 'A place where flowers grow.', '🌷'),
    const WordPuzzle('PLANET', 'Earth is one of these.', '🪐'),
    const WordPuzzle('PENCIL', 'You can draw and write with it.', '✏️'),
    const WordPuzzle('FRIEND', 'Someone kind who plays with you.', '🧑‍🤝‍🧑'),
    const WordPuzzle('FLOWER', 'A colorful part of some plants.', '🌼'),
    const WordPuzzle('MONKEY', 'A playful animal that climbs.', '🐒'),
    const WordPuzzle('MARKET', 'A place to shop with a grown-up.', '🛒'),
    const WordPuzzle('RAINBOW', 'A colorful arc after rain.', '🌈'),
  ],
};

class BubbleLevel {
  const BubbleLevel(this.prompt, this.target, this.options, this.emoji);

  final String prompt;
  final String target;
  final List<String> options;
  final String emoji;
}

class MatchLevel {
  const MatchLevel(this.prompt, this.left, this.right, this.pairs);

  final String prompt;
  final List<String> left;
  final List<String> right;
  final List<int> pairs;
}

final bubbleLevelsByAge = <String, List<BubbleLevel>>{
  for (final age in ageBands)
    age: [
      const BubbleLevel('Pop the red fruit!', '🍎', ['🍎', '🍌', '🍇', '🍐'], '🔴'),
      const BubbleLevel('Pop the animal that says woof!', '🐶', ['🐶', '🐱', '🐸', '🐟'], '🐾'),
      const BubbleLevel('Pop the sunny shape!', '☀️', ['⭐', '☀️', '🌙', '☁️'], '🌞'),
      const BubbleLevel('Pop a triangle!', '🔺', ['🟦', '🔺', '⚪', '🟩'], '📐'),
      const BubbleLevel('Pop the hopping friend!', '🐰', ['🐢', '🐰', '🐘', '🐧'], '🐇'),
      const BubbleLevel('Pop the blue thing!', '🫐', ['🍓', '🍋', '🫐', '🍊'], '🔵'),
      const BubbleLevel('Pop the thing that flies!', '🦋', ['🐟', '🦋', '🐌', '🐸'], '🪽'),
      const BubbleLevel('Pop the round ball!', '⚽', ['📘', '⚽', '🧱', '🧦'], '⭕'),
      const BubbleLevel('Pop the letter B!', 'B', ['A', 'B', 'C', 'D'], '🔤'),
      const BubbleLevel('Pop the storybook owl!', '🦉', ['🦉', '🦊', '🐻', '🦌'], '📖'),
    ],
};

final matchLevelsByAge = <String, List<MatchLevel>>{
  for (final age in ageBands)
    age: [
      const MatchLevel('Match each friend to its sound.', ['🐶', '🐱', '🐸'], ['meow', 'ribbit', 'woof'], [2, 0, 1]),
      const MatchLevel('Match each shape to its name.', ['🔺', '⚪', '🟦'], ['circle', 'square', 'triangle'], [2, 0, 1]),
      const MatchLevel('Match each color to its friend.', ['🔴', '🟡', '🔵'], ['blue', 'red', 'yellow'], [1, 2, 0]),
      const MatchLevel('Match each letter to a word.', ['A', 'B', 'C'], ['cat', 'apple', 'ball'], [1, 2, 0]),
      const MatchLevel('Match each animal to its home.', ['🐦', '🐝', '🐟'], ['pond', 'nest', 'hive'], [1, 2, 0]),
      const MatchLevel('Match each number to a group.', ['1', '2', '3'], ['🍓🍓🍓', '🍎', '🍌🍌'], [1, 2, 0]),
      const MatchLevel('Match each food to its color.', ['🍋', '🍇', '🍓'], ['red', 'purple', 'yellow'], [2, 1, 0]),
      const MatchLevel('Match each friend to its movement.', ['🐰', '🐍', '🐟'], ['swim', 'hop', 'slither'], [1, 2, 0]),
      const MatchLevel('Match each thing to the right place.', ['📘', '🛏️', '🥄'], ['bedroom', 'bookshelf', 'table with grown-up'], [1, 0, 2]),
      const MatchLevel('Match the beginning sound.', ['M', 'S', 'B'], ['ball', 'moon', 'sun'], [1, 2, 0]),
    ],
};

class MoralStoryPage {
  const MoralStoryPage(this.emoji, this.english, this.hindi, this.romanHindi);

  final String emoji;
  final String english;
  final String hindi;
  final String romanHindi;
}

class MoralStory {
  const MoralStory(this.title, this.emoji, this.pages, this.moral, this.moralHindi, this.moralRomanHindi);

  final String title;
  final String emoji;
  final List<MoralStoryPage> pages;
  final String moral;
  final String moralHindi;
  final String moralRomanHindi;
}

const moralStories = [
  MoralStory('The Lion and the Mouse', '🦁', [
    MoralStoryPage('🦁', 'A kind mouse met a sleepy lion.', 'एक दयालु चूहा सोते हुए शेर से मिला।', 'Ek dayalu chuha sote hue sher se mila.'),
    MoralStoryPage('🪢', 'Later, the lion was caught in a gentle net.', 'बाद में शेर एक जाल में फँस गया।', 'Baad mein sher ek jaal mein phans gaya.'),
    MoralStoryPage('🐭', 'The little mouse nibbled the rope and helped.', 'छोटे चूहे ने रस्सी कुतरकर मदद की।', 'Chhote chuhe ne rassi kutarkar madad ki.'),
    MoralStoryPage('🤝', 'Small friends can do big, kind things.', 'छोटे दोस्त भी बड़ी मदद कर सकते हैं।', 'Chhote dost bhi badi madad kar sakte hain.'),
  ], 'Kindness can come from anyone.', 'दयालुता किसी से भी मिल सकती है।', 'Dayaluta kisi se bhi mil sakti hai.'),
  MoralStory('The Clever Thirsty Crow', '🐦‍⬛', [
    MoralStoryPage('☀️', 'A thirsty crow found a little water in a pot.', 'एक प्यासे कौए को घड़े में थोड़ा पानी मिला।', 'Ek pyase kauwe ko ghade mein thoda paani mila.'),
    MoralStoryPage('🪨', 'The water was too low to reach.', 'पानी बहुत नीचे था।', 'Paani bahut neeche tha.'),
    MoralStoryPage('🪨', 'The crow asked a grown-up and used safe big pebbles.', 'कौए ने बड़े कंकड़ डालकर पानी ऊपर किया।', 'Kauwe ne bade kankar daalkar paani upar kiya.'),
    MoralStoryPage('💡', 'Patient thinking helps solve problems.', 'धैर्य से सोचने पर हल मिलता है।', 'Dhairya se sochne par hal milta hai.'),
  ], 'Keep thinking and ask for help.', 'सोचते रहो और मदद माँगो।', 'Sochte raho aur madad mango.'),
  MoralStory('The Hare and the Tortoise', '🐢', [
    MoralStoryPage('🐇', 'A hare raced a steady tortoise.', 'एक खरगोश ने कछुए के साथ दौड़ लगाई।', 'Ek khargosh ne kachhue ke saath daud lagai.'),
    MoralStoryPage('🌳', 'The hare rested safely beside a tree.', 'खरगोश पेड़ के पास आराम करने लगा।', 'Khargosh ped ke paas aaram karne laga.'),
    MoralStoryPage('🐢', 'The tortoise kept going, one careful step at a time.', 'कछुआ धीरे-धीरे चलता रहा।', 'Kachhua dheere-dheere chalta raha.'),
    MoralStoryPage('🏁', 'Steady effort can reach a happy finish.', 'लगातार कोशिश से मंज़िल मिलती है।', 'Lagatar koshish se manzil milti hai.'),
  ], 'Keep trying at your own pace.', 'अपनी गति से कोशिश करते रहो।', 'Apni gati se koshish karte raho.'),
  MoralStory('The Monkey and the Crocodile', '🐒', [
    MoralStoryPage('🥭', 'A monkey shared sweet fruit with a crocodile.', 'बंदर ने मगरमच्छ के साथ मीठे फल बाँटे।', 'Bandar ne magarmachh ke saath meethe phal baante.'),
    MoralStoryPage('🌊', 'One day the crocodile asked the monkey to visit.', 'एक दिन मगरमच्छ ने बंदर को बुलाया।', 'Ek din magarmachh ne bandar ko bulaya.'),
    MoralStoryPage('🧠', 'The monkey stayed calm and asked to return to the tree.', 'बंदर शांत रहा और पेड़ पर लौट गया।', 'Bandar shaant raha aur ped par laut gaya.'),
    MoralStoryPage('🌳', 'Good friends keep each other safe and honest.', 'अच्छे दोस्त एक-दूसरे का ध्यान रखते हैं।', 'Achhe dost ek-doosre ka dhyan rakhte hain.'),
  ], 'Choose friends who treat you kindly.', 'दयालु दोस्त चुनो।', 'Dayalu dost chuno.'),
  MoralStory('The Honest Woodcutter', '🪓', [
    MoralStoryPage('🌲', 'A woodcutter carefully worked near the forest.', 'एक लकड़हारा जंगल के पास काम करता था।', 'Ek lakadhara jungle ke paas kaam karta tha.'),
    MoralStoryPage('💧', 'A tool slipped into the water.', 'उसका औज़ार पानी में गिर गया।', 'Uska auzar paani mein gir gaya.'),
    MoralStoryPage('✨', 'He told the truth when a helper asked what happened.', 'उसने सच बताया कि क्या हुआ था।', 'Usne sach bataya ki kya hua tha.'),
    MoralStoryPage('💛', 'Honesty helps people trust one another.', 'सच बोलने से भरोसा बढ़ता है।', 'Sach bolne se bharosa badhta hai.'),
  ], 'Tell the truth with courage.', 'हिम्मत से सच बोलो।', 'Himmat se sach bolo.'),
  MoralStory('The Elephant and the Ants', '🐘', [
    MoralStoryPage('🐘', 'A big elephant walked carefully through the woods.', 'एक बड़ा हाथी जंगल में धीरे चला।', 'Ek bada haathi jungle mein dheere chala.'),
    MoralStoryPage('🐜', 'Tiny ants asked him to watch where he stepped.', 'छोटी चींटियों ने रास्ता देखने को कहा।', 'Chhoti cheentiyon ne raasta dekhne ko kaha.'),
    MoralStoryPage('👣', 'The elephant slowed down and made room for them.', 'हाथी धीरे चला और उन्हें रास्ता दिया।', 'Haathi dheere chala aur unhen raasta diya.'),
    MoralStoryPage('🌱', 'Every creature deserves gentle care.', 'हर जीव को प्यार और ध्यान चाहिए।', 'Har jeev ko pyaar aur dhyan chahiye.'),
  ], 'Be gentle with everyone.', 'सबके साथ प्यार से रहो।', 'Sabke saath pyaar se raho.'),
  MoralStory('The Fox and the Grapes', '🦊', [
    MoralStoryPage('🍇', 'A fox saw grapes high on a vine.', 'लोमड़ी ने बेल पर ऊँचे अंगूर देखे।', 'Lomdi ne bel par oonche angoor dekhe.'),
    MoralStoryPage('🦊', 'The fox tried a safe jump, but could not reach.', 'लोमड़ी ने कोशिश की, पर अंगूर दूर थे।', 'Lomdi ne koshish ki, par angoor door the.'),
    MoralStoryPage('🌿', 'She asked a taller friend to help instead.', 'उसने एक बड़े दोस्त से मदद माँगी।', 'Usne ek bade dost se madad maangi.'),
    MoralStoryPage('🤗', 'Asking for help is a smart choice.', 'मदद माँगना समझदारी है।', 'Madad maangna samajhdari hai.'),
  ], 'It is okay to ask for help.', 'मदद माँगना ठीक है।', 'Madad maangna theek hai.'),
  MoralStory('The Two Friends and the Bear', '🐻', [
    MoralStoryPage('🧑‍🤝‍🧑', 'Two friends walked together with a grown-up nearby.', 'दो दोस्त साथ-साथ चल रहे थे।', 'Do dost saath-saath chal rahe the.'),
    MoralStoryPage('🐻', 'They saw a bear from far away and stayed safe.', 'उन्होंने दूर से भालू देखा और सुरक्षित रहे।', 'Unhone door se bhalu dekha aur surakshit rahe.'),
    MoralStoryPage('👨‍👩‍👧', 'They called their grown-up and followed the safe path.', 'उन्होंने बड़े को बुलाया और सुरक्षित रास्ता लिया।', 'Unhone bade ko bulaya aur surakshit raasta liya.'),
    MoralStoryPage('🛡️', 'Good friends help each other find safety.', 'अच्छे दोस्त सुरक्षित रहने में मदद करते हैं।', 'Achhe dost surakshit rehne mein madad karte hain.'),
  ], 'Stay together and ask a grown-up for help.', 'साथ रहो और बड़े से मदद माँगो।', 'Saath raho aur bade se madad mango.'),
  MoralStory('The Ant and the Dove', '🕊️', [
    MoralStoryPage('🐜', 'An ant slipped near a stream.', 'एक चींटी पानी के पास फिसल गई।', 'Ek cheenti paani ke paas phisal gayi.'),
    MoralStoryPage('🍃', 'A dove dropped a leaf nearby.', 'कबूतर ने पास में एक पत्ता गिराया।', 'Kabootar ne paas mein ek patta giraya.'),
    MoralStoryPage('🐜', 'The ant climbed onto the leaf and got to safety.', 'चींटी पत्ते पर चढ़कर सुरक्षित हो गई।', 'Cheenti patte par chadhkar surakshit ho gayi.'),
    MoralStoryPage('💞', 'A small act of help can mean a lot.', 'छोटी मदद भी बहुत काम आती है।', 'Chhoti madad bhi bahut kaam aati hai.'),
  ], 'A little kindness can make a big difference.', 'छोटी दया बड़ा बदलाव ला सकती है।', 'Chhoti daya bada badlav la sakti hai.'),
  MoralStory('The Wise Rabbit and the Lion', '🐇', [
    MoralStoryPage('🦁', 'A lion frightened the forest friends.', 'शेर से जंगल के दोस्त डरते थे।', 'Sher se jungle ke dost darte the.'),
    MoralStoryPage('🐇', 'A wise rabbit made a plan with the grown-up animals.', 'खरगोश ने सबके साथ एक योजना बनाई।', 'Khargosh ne sabke saath yojana banai.'),
    MoralStoryPage('💧', 'They showed the lion his reflection in a quiet pond.', 'उन्होंने शेर को तालाब में उसकी परछाईं दिखाई।', 'Unhone sher ko talab mein uski parchhai dikhai.'),
    MoralStoryPage('🧠', 'Clever thinking and teamwork can solve hard problems.', 'समझदारी और मिलकर काम करना मदद करता है।', 'Samajhdari aur milkar kaam karna madad karta hai.'),
  ], 'Think calmly and work together.', 'शांत सोचो और मिलकर काम करो।', 'Shaant socho aur milkar kaam karo.'),
  MoralStory('The Little Bird’s Big Rainy Day', '🐤', [
    MoralStoryPage('🌧️', 'Rain began while a little bird played.', 'खेलते समय बारिश शुरू हुई।', 'Khelte samay baarish shuru hui.'),
    MoralStoryPage('🌳', 'The bird found shelter with its family.', 'चिड़िया ने अपने परिवार के साथ आश्रय लिया।', 'Chidiya ne apne parivar ke saath aashray liya.'),
    MoralStoryPage('☔', 'Everyone waited together until the rain slowed.', 'सबने साथ बैठकर बारिश रुकने का इंतज़ार किया।', 'Sabne saath baithkar baarish rukne ka intezar kiya.'),
    MoralStoryPage('🏡', 'When you feel unsure, find a trusted grown-up.', 'घबराहट हो तो भरोसेमंद बड़े के पास जाओ।', 'Ghabrahat ho to bharosemand bade ke paas jao.'),
  ], 'Trusted grown-ups help us feel safe.', 'भरोसेमंद बड़े हमें सुरक्षित रखते हैं।', 'Bharosemand bade hamen surakshit rakhte hain.'),
  MoralStory('The Turtle and the Geese', '🐢', [
    MoralStoryPage('🪷', 'A turtle wanted to visit a lovely lake.', 'कछुआ सुंदर झील देखना चाहता था।', 'Kachhua sundar jheel dekhna chahta tha.'),
    MoralStoryPage('🪿', 'Two geese offered to help him travel safely.', 'दो हंसों ने उसे सुरक्षित जाने में मदद की।', 'Do hanson ne use surakshit jaane mein madad ki.'),
    MoralStoryPage('🤫', 'They asked the turtle to listen carefully and stay quiet.', 'उन्होंने कछुए से ध्यान से सुनने और चुप रहने को कहा।', 'Unhone kachhue se dhyan se sunne aur chup rehne ko kaha.'),
    MoralStoryPage('🌟', 'The turtle listened and reached the lake with his friends.', 'कछुए ने बात मानी और दोस्तों के साथ झील पहुँचा।', 'Kachhue ne baat maani aur doston ke saath jheel pahuncha.'),
  ], 'Listen carefully to safe, helpful advice.', 'सुरक्षित और अच्छी सलाह ध्यान से सुनो।', 'Surakshit aur achhi salah dhyan se suno.'),
];

final moralStoriesByAge = <String, List<MoralStory>>{
  for (final age in ageBands) age: moralStories,
};

class FirstWord {
  const FirstWord(this.english, this.hindi, this.emoji, this.sentence);

  final String english;
  final String hindi;
  final String emoji;
  final String sentence;
}

const firstWords = [
  FirstWord('Mumma', 'मम्मा', '👩', 'Mumma gives me a warm smile.'),
  FirstWord('Papa', 'पापा', '👨', 'Papa waves hello.'),
  FirstWord('Dada', 'दादा', '👴', 'Dada tells me a little story.'),
  FirstWord('Dadi', 'दादी', '👵', 'Dadi gives me a kind hug.'),
  FirstWord('Nana', 'नाना', '👴🏻', 'Nana smiles when we play.'),
  FirstWord('Nani', 'नानी', '👵🏻', 'Nani shares a happy song.'),
  FirstWord('Bhaiya', 'भैया', '👦', 'Bhaiya can play a gentle game.'),
  FirstWord('Didi', 'दीदी', '👧', 'Didi can read a picture book.'),
  FirstWord('Pani', 'पानी', '💧', 'Pani helps us feel fresh.'),
  FirstWord('Bye-Bye', 'बाय-बाय', '👋', 'We wave and say bye-bye.'),
];

class MannersScenario {
  const MannersScenario(this.title, this.emoji, this.situation, this.correct, this.other, this.hindi);

  final String title;
  final String emoji;
  final String situation;
  final String correct;
  final String other;
  final String hindi;
}

const mannersScenarios = [
  MannersScenario('Good Morning', '🌅', 'You wake up and see your family.', 'Good Morning!', 'See you later!', 'सुबह उठकर कहो: सुप्रभात।'),
  MannersScenario('Good Evening', '🌇', 'You come home as the sun goes down.', 'Good Evening!', 'Good night, morning!', 'शाम को कहो: शुभ संध्या।'),
  MannersScenario('Thank You', '🎁', 'A friend gives you a toy to borrow.', 'Thank you!', 'Give it back silently.', 'मदद या चीज़ मिलने पर धन्यवाद कहो।'),
  MannersScenario('Say Sorry', '🧩', 'You accidentally bump a block tower.', 'I’m sorry. Can I help?', 'It was not my turn!', 'गलती हो जाए तो प्यार से माफ़ी माँगो।'),
  MannersScenario('Ask Please', '🖍️', 'You would like to use a crayon.', 'May I use it, please?', 'Give it to me now!', 'माँगते समय कृपया कहो।'),
  MannersScenario('Excuse Me', '🚶', 'You need to walk past two people.', 'Excuse me, please.', 'Move out of my way!', 'रास्ता लेते समय क्षमा कीजिए कहो।'),
  MannersScenario('May I Come In?', '🚪', 'A classroom door is closed.', 'May I come in?', 'Walk in without asking.', 'अंदर आने से पहले पूछो।'),
  MannersScenario('Share with Friends', '🧸', 'Your friend is waiting for a turn with the ball.', 'Let’s take turns.', 'I will keep it all day.', 'दोस्तों के साथ बारी-बारी से खेलो।'),
  MannersScenario('Offer Help', '📚', 'A friend drops a few books.', 'Can I help you?', 'Walk away laughing.', 'दोस्त की मदद करने की पेशकश करो।'),
  MannersScenario('Listen Kindly', '👂', 'A friend is telling you about their day.', 'I’m listening.', 'Talk over them.', 'जब दोस्त बोले तो ध्यान से सुनो।'),
  MannersScenario('Greet a Guest', '🏡', 'A visitor arrives with your grown-up.', 'Hello, welcome!', 'Hide and shout.', 'मेहमान का प्यार से स्वागत करो।'),
  MannersScenario('Wait Your Turn', '🎠', 'Another child is using the swing.', 'I can wait for my turn.', 'Push in front.', 'अपनी बारी का इंतज़ार करो।'),
];

class DiyStepData {
  const DiyStepData(this.english, this.hindi, this.romanHindi);

  final String english;
  final String hindi;
  final String romanHindi;
}

class DiyProject {
  const DiyProject(this.id, this.title, this.hindiTitle, this.emoji, this.steps, {this.craft = false});

  final String id;
  final String title;
  final String hindiTitle;
  final String emoji;
  final List<DiyStepData> steps;
  final bool craft;
}

const _toyIdeas = [
  ('big-blocks', 'Stack Big Blocks', 'बड़े ब्लॉक जमाओ', '🧱',
    'Put one large block on the floor, then place another safely on top. Count as you build.',
    'एक बड़ा ब्लॉक नीचे रखो और दूसरा ऊपर जमाओ। साथ में गिनो।',
    'Ek bada block neeche rakho aur doosra upar jamao. Saath mein gino.'),
  ('ball-sizes', 'Sort Big and Small Balls', 'बड़ी और छोटी गेंदें छाँटो', '⚽',
    'Roll one big ball and one small ball to two separate spots with your grown-up.',
    'एक बड़ी और एक छोटी गेंद को अलग जगह तक लुढ़काओ।',
    'Ek badi aur ek chhoti gend ko alag jagah tak ludhkao.'),
  ('shape-holes', 'Match Shapes Together', 'आकार मिलाओ', '🔺',
    'Choose one large shape and match it to the same shape picture or wide opening.',
    'एक बड़ा आकार चुनो और उसे उसी आकार की तस्वीर से मिलाओ।',
    'Ek bada aakar chuno aur use usi aakar ki tasveer se milao.'),
  ('red-yellow', 'Find Red and Yellow Toys', 'लाल और पीले खिलौने ढूँढो', '🟥',
    'Point to one red toy and one yellow toy. Say each color with your grown-up.',
    'एक लाल और एक पीला खिलौना दिखाओ और रंग बोलो।',
    'Ek laal aur ek peela khilauna dikhao aur rang bolo.'),
  ('roll-ball', 'Roll a Ball to a Grown-up', 'बड़े को गेंद लुढ़काओ', '🏀',
    'Sit on the floor in a clear space and roll a soft ball gently to your grown-up.',
    'खाली जगह में बैठकर नरम गेंद धीरे से बड़े की ओर लुढ़काओ।',
    'Khaali jagah mein baithkar naram gend dheere se bade ki or ludhkao.'),
  ('toy-pairs', 'Find Two Toy Friends', 'दो खिलौना दोस्त ढूँढो', '🧸',
    'Find two toys that look the same and place them side by side.',
    'एक जैसे दिखने वाले दो खिलौने ढूँढकर पास रखो।',
    'Ek jaise dikhne wale do khilaune dhoondhkar paas rakho.'),
  ('soft-touch', 'Touch Soft and Bumpy Toys', 'नरम और उभरे खिलौने छुओ', '🪁',
    'With your grown-up, gently touch a soft toy and a textured toy. Tell how they feel.',
    'बड़े के साथ नरम और उभरा खिलौना छुओ और उसका एहसास बताओ।',
    'Bade ke saath naram aur ubhra khilauna chhoo aur uska ehsaas batao.'),
  ('basket-drop', 'Drop Large Toys in a Basket', 'बड़ी टोकरी में खिलौने रखो', '🧺',
    'Pick up one large toy at a time and place it gently into a low basket.',
    'एक-एक बड़ा खिलौना उठाकर नीचे रखी टोकरी में डालो।',
    'Ek-ek bada khilauna uthakar neeche rakhi tokri mein dalo.'),
  ('animal-sounds', 'Copy a Toy Animal Sound', 'खिलौना जानवर की आवाज़ निकालो', '🐮',
    'Choose a toy animal, look at its picture, and make its gentle sound together.',
    'खिलौना जानवर चुनो, उसकी तस्वीर देखो और आवाज़ निकालो।',
    'Khilauna jaanvar chuno, uski tasveer dekho aur awaaz nikalo.'),
  ('color-tower', 'Build a Color Tower', 'रंगीन मीनार बनाओ', '🌈',
    'Stack large blocks in two colors, saying each color as you add a block.',
    'दो रंगों के बड़े ब्लॉक जमाओ और हर रंग का नाम बोलो।',
    'Do rangon ke bade block jamao aur har rang ka naam bolo.'),
];

List<DiyProject> _makeToyProjects() => [
      for (final idea in _toyIdeas)
        DiyProject(
          idea.$1,
          idea.$2,
          idea.$3,
          idea.$4,
          [
            const DiyStepData('Find a clear spot and ask your grown-up to bring large, safe toys.', 'खाली जगह चुनो और बड़े से सुरक्षित खिलौने लाने को कहो।', 'Khaali jagah chuno aur bade se surakshit khilaune laane ko kaho.'),
            DiyStepData(idea.$5, idea.$6, idea.$7),
            const DiyStepData('Try the play idea one more time. Your grown-up can help keep things steady.', 'एक बार फिर कोशिश करो। बड़े चीज़ों को सँभालने में मदद करेंगे।', 'Ek baar phir koshish karo. Bade cheezon ko sambhalne mein madad karenge.'),
            const DiyStepData('Show your grown-up what you discovered and say, “I did it!”', 'बड़े को दिखाओ और कहो, “मैंने कर लिया!”', 'Bade ko dikhao aur kaho, “Maine kar liya!”'),
          ],
        ),
    ];

final toyActivitiesByAge = <String, List<DiyProject>>{
  '2-3': _makeToyProjects(),
  '3-4': _makeToyProjects(),
};

const _craftFinishes = [
  ('boat', 'Paper Water Boat', 'कागज़ की नाव', '⛵', 'Fold the paper in half, then fold the top corners toward the middle.', 'कागज़ मोड़ो और ऊपर के कोने बीच में लाओ।', 'Kagaz modo aur upar ke kone beech mein lao.', 'Open the bottom gently and flatten it into a diamond.', 'नीचे से खोलकर हीरे जैसा बनाओ।', 'Neeche se kholkar heere jaisa banao.'),
  ('airplane', 'Paper Airplane', 'कागज़ का हवाई जहाज़', '✈️', 'Fold the paper lengthwise and open it to find the middle line.', 'कागज़ को लंबाई में मोड़कर बीच की रेखा बनाओ।', 'Kagaz ko lambai mein modkar beech ki rekha banao.', 'Fold both top corners to the middle line.', 'ऊपर के दोनों कोने बीच की रेखा तक मोड़ो।', 'Upar ke dono kone beech ki rekha tak modo.'),
  ('dog', 'Origami Dog Face', 'कागज़ का कुत्ता', '🐶', 'Fold a square paper corner to corner into a triangle.', 'चौकोर कागज़ को कोने से कोने तक मोड़ो।', 'Chaukor kagaz ko kone se kone tak modo.', 'Fold two corners down to make floppy ears.', 'दोनों कोने नीचे मोड़कर कान बनाओ।', 'Dono kone neeche modkar kaan banao.'),
  ('fan', 'Paper Fan', 'कागज़ का पंखा', '🪭', 'Place a long sheet of paper in front of you.', 'लंबा कागज़ सामने रखो।', 'Lamba kagaz saamne rakho.', 'Fold one small strip forward, then one strip back.', 'एक पट्टी आगे और एक पट्टी पीछे मोड़ो।', 'Ek patti aage aur ek patti peeche modo.'),
  ('leaf', 'Leaf Painting', 'पत्ते की छाप', '🍃', 'Ask your grown-up for a clean fallen leaf and washable paint.', 'बड़े से साफ़ पत्ता और धुलने वाला रंग माँगो।', 'Bade se saaf patta aur dhulne wala rang maango.', 'With grown-up help, dab paint on one side of the leaf.', 'बड़े की मदद से पत्ते पर रंग लगाओ।', 'Bade ki madad se patte par rang lagao.'),
  ('collage', 'Big Button Collage', 'बटन की रंगीन तस्वीर', '🔵', 'Use only large buttons with a grown-up watching closely.', 'बड़े बटन केवल बड़े की निगरानी में लो।', 'Bade button keval bade ki nigraani mein lo.', 'Arrange the buttons on paper before using child-safe glue.', 'गोंद लगाने से पहले बटन कागज़ पर सजाओ।', 'Gond lagane se pehle button kagaz par sajao.'),
  ('chain', 'Paper Color Chain', 'कागज़ की रंगीन माला', '🌈', 'Ask your grown-up to prepare wide paper strips.', 'बड़े से चौड़ी कागज़ की पट्टियाँ तैयार करवाओ।', 'Bade se chaudi kagaz ki pattiyan taiyar karvao.', 'Loop one strip into a ring and add the next strip.', 'एक पट्टी का छल्ला बनाकर दूसरी जोड़ो।', 'Ek patti ka chhalla banakar doosri jodo.'),
  ('crown', 'Paper Crown', 'कागज़ का मुकुट', '👑', 'Ask your grown-up to prepare a wide paper band that fits gently.', 'बड़े से सिर के लिए चौड़ी कागज़ की पट्टी बनवाओ।', 'Bade se sir ke liye chaudi kagaz ki patti banvao.', 'Decorate the band with big crayons or stickers.', 'पट्टी को बड़े क्रेयॉन या स्टिकर से सजाओ।', 'Patti ko bade crayon ya sticker se sajao.'),
  ('card', 'Kindness Greeting Card', 'प्यार भरा शुभकामना कार्ड', '💌', 'Fold a sheet of paper in half with your grown-up.', 'बड़े के साथ कागज़ को आधा मोड़ो।', 'Bade ke saath kagaz ko aadha modo.', 'Draw a cheerful picture for someone you care about.', 'किसी प्यारे इंसान के लिए खुश तस्वीर बनाओ।', 'Kisi pyare insaan ke liye khush tasveer banao.'),
  ('bookmark', 'Rainbow Bookmark', 'इंद्रधनुषी किताब निशान', '🔖', 'Ask your grown-up to cut a wide paper rectangle.', 'बड़े से चौड़ा कागज़ का आयत कटवाओ।', 'Bade se chauda kagaz ka aayat katvao.', 'Draw large rainbow stripes with crayons.', 'क्रेयॉन से इंद्रधनुष की बड़ी धारियाँ बनाओ।', 'Crayon se indradhanush ki badi dhaariyan banao.'),
];

const _paperBoatSteps = [
  DiyStepData(
    'Fold the paper in half and press along the center crease.',
    'कागज़ को आधा मोड़ो और बीच की सिलवट दबाओ।',
    'Kagaz ko aadha modo aur beech ki silvat dabao.',
  ),
  DiyStepData(
    'Fold both top corners inward to make a triangle roof.',
    'छत जैसा त्रिकोण बनाने के लिए ऊपर के दोनों कोने अंदर मोड़ो।',
    'Chhat jaisa trikone banane ke liye upar ke dono kone andar modo.',
  ),
  DiyStepData(
    'Fold the bottom flaps up, then open and flatten the paper into a diamond.',
    'नीचे की पट्टियाँ ऊपर मोड़ो, फिर खोलकर कागज़ को हीरे जैसा दबाओ।',
    'Neeche ki pattiyan upar modo, phir kholkar kagaz ko heere jaisa dabao.',
  ),
  DiyStepData(
    'Pull the two sides apart to open your finished boat. Float it with a grown-up.',
    'तैयार नाव खोलने के लिए दोनों किनारे खींचो। बड़े के साथ इसे पानी पर तैराओ।',
    'Taiyar naav kholne ke liye dono kinare kheencho. Bade ke saath ise paani par tarao.',
  ),
];

final paperCraftsByAge = <String, List<DiyProject>>{
  for (final age in ['4-5', '5-6'])
    age: [
      for (final craft in _craftFinishes)
        DiyProject(
          craft.$1,
          craft.$2,
          craft.$3,
          craft.$4,
          craft.$1 == 'boat' ? _paperBoatSteps : [
            const DiyStepData('Gather paper, crayons, and a grown-up helper. Keep scissors with the grown-up.', 'कागज़, क्रेयॉन और बड़े को पास बुलाओ। कैंची बड़े के पास रहे।', 'Kagaz, crayon aur bade ko paas bulao. Kainchi bade ke paas rahe.'),
            DiyStepData(craft.$5, craft.$6, craft.$7),
            DiyStepData(craft.$8, craft.$9, craft.$10),
            const DiyStepData('Add your own colors, show your grown-up, and tidy the table together.', 'अपने रंग भरो, बड़े को दिखाओ और साथ में जगह साफ़ करो।', 'Apne rang bharo, bade ko dikhao aur saath mein jagah saaf karo.'),
          ],
          craft: true,
        ),
    ],
};
