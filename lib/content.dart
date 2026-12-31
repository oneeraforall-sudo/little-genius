import 'package:flutter/material.dart';

const ageBands = ['2-3', '3-4', '4-5', '5-6'];

String ageLabel(String band) => '$band years';

class Mission {
  const Mission({
    required this.id,
    required this.title,
    required this.instruction,
    required this.emoji,
    this.pack,
  });

  final String id;
  final String title;
  final String instruction;
  final String emoji;
  final String? pack;
}

const missionsByAge = <String, List<Mission>>{
  '2-3': [
    Mission(id: 'red', title: 'Find something RED', instruction: 'With your grown-up nearby, point to one red toy or picture in the room.', emoji: '❤️'),
    Mission(id: 'soft', title: 'Touch something SOFT', instruction: 'Ask your grown-up to help you find a soft blanket or pillow. Give it a gentle touch.', emoji: '🧸'),
    Mission(id: 'round', title: 'Spot a ROUND shape', instruction: 'Look around together and point to something round, like a ball or a plate.', emoji: '🔵'),
    Mission(id: 'big-book', title: 'Find a BIG book', instruction: 'Choose a big picture book with your grown-up. Can you point to your favorite picture?', emoji: '📚'),
    Mission(id: 'yellow', title: 'Find something YELLOW', instruction: 'Look for one yellow thing you can see. Point to it and say yellow together.', emoji: '🌞'),
    Mission(id: 'two-socks', title: 'Find TWO socks', instruction: 'Ask your grown-up to bring two clean socks. Can you put them side by side?', emoji: '🧦'),
    Mission(id: 'animal-picture', title: 'Find an animal picture', instruction: 'Find an animal in a book or picture. Make the animal sound together.', emoji: '🐻'),
    Mission(id: 'pillow-taps', title: 'Tap a pillow THREE times', instruction: 'With your grown-up, find a pillow and tap it gently three times: one, two, three.', emoji: '☁️'),
    Mission(id: 'spoon', title: 'Spot a spoon', instruction: 'Ask your grown-up to show you a spoon away from the stove. Point to it; grown-ups handle kitchen things.', emoji: '🥄'),
    Mission(id: 'wave', title: 'Wave hello', instruction: 'Find your grown-up, give a big friendly wave, and say hello!', emoji: '👋'),
  ],
  '3-4': [
    Mission(id: 'blue', title: 'Find something BLUE', instruction: 'Find one blue object in the room. Tell your grown-up what color it is.', emoji: '🩵'),
    Mission(id: 'three-blocks', title: 'Stack THREE blocks', instruction: 'With a grown-up nearby, stack three large safe blocks. Count each one together.', emoji: '🧱'),
    Mission(id: 'soft-hard', title: 'Compare SOFT and HARD', instruction: 'With your grown-up, touch a pillow and a large book. Which one feels softer?', emoji: '🪶'),
    Mission(id: 'square', title: 'Spot a SQUARE', instruction: 'Look for a square shape in a book, toy, or picture. Point to its four corners.', emoji: '🟩'),
    Mission(id: 'two-fruits', title: 'Find TWO fruit pictures', instruction: 'Look through a picture book or package with your grown-up and find two fruit pictures.', emoji: '🍎'),
    Mission(id: 'long-short', title: 'Find LONG and SHORT', instruction: 'With a grown-up, compare two safe objects. Point to the longer one and the shorter one.', emoji: '📏'),
    Mission(id: 'three-claps', title: 'Clap a little pattern', instruction: 'Clap two times, pause, then clap one time. Ask your grown-up to copy you.', emoji: '👏'),
    Mission(id: 'green', title: 'Find something GREEN', instruction: 'Find one green thing you can see. Point to it without climbing or reaching.', emoji: '🍃'),
    Mission(id: 'count-books', title: 'Count TWO books', instruction: 'With your grown-up, choose two books from a low shelf and count them together.', emoji: '📖'),
    Mission(id: 'animal-move', title: 'Move like a bunny', instruction: 'In a clear space with your grown-up, do three tiny bunny hops or pretend hops.', emoji: '🐇'),
  ],
  '4-5': [
    Mission(id: 'letter-m', title: 'Find something starting with M', instruction: 'With your grown-up, find a safe object or picture whose name starts with the M sound.', emoji: 'Ⓜ️'),
    Mission(id: 'five-toys', title: 'Count FIVE toys', instruction: 'Choose five large toys from the floor with a grown-up. Touch and count each one.', emoji: '🧸'),
    Mission(id: 'color-pattern', title: 'Make a color pattern', instruction: 'Use three large safe objects to make a red-blue-red pattern with your grown-up.', emoji: '🔴'),
    Mission(id: 'triangle', title: 'Find a TRIANGLE', instruction: 'Look in a book or around the room for a triangle. Point to each of its three sides.', emoji: '🔺'),
    Mission(id: 'rhyming', title: 'Find a rhyming pair', instruction: 'Say cat and hat with a grown-up. Can you think of another word that rhymes with cat?', emoji: '🎩'),
    Mission(id: 'three-sounds', title: 'Listen for THREE sounds', instruction: 'Sit with your grown-up and listen quietly. Name three sounds you can hear.', emoji: '👂'),
    Mission(id: 'big-small', title: 'Sort BIG and SMALL', instruction: 'With a grown-up, choose three large safe toys and three small safe toys and sort them.', emoji: '🪆'),
    Mission(id: 'five-steps', title: 'Count FIVE steps', instruction: 'In a clear room with a grown-up holding your hand, take five slow steps and count.', emoji: '👣'),
    Mission(id: 'story-start', title: 'Tell a tiny story', instruction: 'Pick a picture in a book and tell your grown-up one sentence about what happens next.', emoji: '📕'),
    Mission(id: 'nature-color', title: 'Spot a nature color', instruction: 'Look out a window with your grown-up. Find something green, brown, or bright in nature.', emoji: '🌳'),
  ],
  '5-6': [
    Mission(id: 'letter-b', title: 'Find THREE things starting with B', instruction: 'With your grown-up, name three safe things that start with the letter B, like book or ball.', emoji: '🔤'),
    Mission(id: 'five-spoons', title: 'Count FIVE spoons', instruction: 'Ask your grown-up to place five spoons on the table, away from the stove. Count them together; grown-ups handle kitchen drawers.', emoji: '🥄'),
    Mission(id: 'skip-count', title: 'Count by TWOS', instruction: 'Count 2, 4, 6, 8 with your grown-up while tapping your knees gently.', emoji: '🔢'),
    Mission(id: 'shape-hunt', title: 'Find TWO triangles', instruction: 'Look in books or pictures with a grown-up and point out two triangles.', emoji: '🔺'),
    Mission(id: 'syllables', title: 'Clap the word SUNSHINE', instruction: 'Say sunshine slowly with your grown-up. Clap its syllables: sun-shine.', emoji: '☀️'),
    Mission(id: 'pattern', title: 'Build an A-B pattern', instruction: 'Line up large safe objects in a red-blue-red-blue pattern with a grown-up.', emoji: '🟦'),
    Mission(id: 'measure', title: 'Measure with steps', instruction: 'With a grown-up in a clear space, count how many small steps cross a rug. No running.', emoji: '📐'),
    Mission(id: 'letter-sound', title: 'Listen for the S sound', instruction: 'Find a picture of something beginning with S. Stretch the first sound together: sss.', emoji: '🐍'),
    Mission(id: 'story-ending', title: 'Imagine a story ending', instruction: 'Choose a picture book and tell your grown-up a kind ending for one character.', emoji: '📚'),
    Mission(id: 'sort-five', title: 'Sort FIVE safe objects', instruction: 'With your grown-up, sort five large toys by color, shape, or what they are used for.', emoji: '🧩'),
  ],
};

const bonusMissions = <String, List<Mission>>{
  'rainy-day-pack': [
    Mission(id: 'rainbow', title: 'Make a color rainbow', instruction: 'With your grown-up, arrange six large colorful toys in rainbow order.', emoji: '🌈', pack: 'rainy-day-pack'),
    Mission(id: 'sound-story', title: 'Make a sound story', instruction: 'Choose a picture and make three gentle sounds that could happen in its story.', emoji: '🎶', pack: 'rainy-day-pack'),
  ],
  'garden-pack': [
    Mission(id: 'window-weather', title: 'Be a weather watcher', instruction: 'Look out the window with your grown-up and describe the sky using two words.', emoji: '🌤️', pack: 'garden-pack'),
    Mission(id: 'leaf-shapes', title: 'Spot a leaf shape', instruction: 'With a grown-up, look at a plant from a safe place. Describe a leaf shape or color.', emoji: '🍀', pack: 'garden-pack'),
  ],
};

class ShortStory {
  const ShortStory({
    required this.title,
    required this.tag,
    required this.emoji,
    required this.colors,
    required this.lines,
    required this.question,
  });

  final String title;
  final String tag;
  final String emoji;
  final List<Color> colors;
  final List<String> lines;
  final String question;

  String get narration => [...lines, question].join(' ');
}

const shortStories = <String, List<ShortStory>>{
  '2-3': [
    ShortStory(title: 'Little Red Ball', tag: 'Colors', emoji: '🔴', colors: [Color(0xFFFFB9A8), Color(0xFFFFD6A5)], lines: ['Red ball, round ball.', 'Roll it gently to a grown-up.', 'Can you see red?'], question: 'Can you point to something red?'),
    ShortStory(title: 'B is for Bear', tag: 'First sounds', emoji: '🐻', colors: [Color(0xFFD8C1A7), Color(0xFFFFE6B8)], lines: ['Buh-buh-bear says hello.', 'Bear gives a big, gentle wave.', 'B is the first sound in bear.'], question: 'Can you wave hello like Bear?'),
    ShortStory(title: 'Sleepy Little Star', tag: 'Mini story', emoji: '⭐', colors: [Color(0xFFB7C7F7), Color(0xFFE4C8FF)], lines: ['A tiny star peeks out.', 'The moon says, hello, little star.', 'They twinkle softly together.'], question: 'Can you make your fingers twinkle?'),
    ShortStory(title: 'One, Two, Duck', tag: 'Counting', emoji: '🦆', colors: [Color(0xFFA8E6CF), Color(0xFFDCEDC1)], lines: ['One yellow duck.', 'Two little feet go tap, tap.', 'Duck paddles home to rest.'], question: 'Can you show one finger?'),
  ],
  '3-4': [
    ShortStory(title: 'The Blue Boat', tag: 'Colors', emoji: '⛵', colors: [Color(0xFFA8D8EA), Color(0xFFCDEFF2)], lines: ['A blue boat floats on a quiet pond.', 'A tiny frog waves from the shore.', 'The boat drifts home very slowly.'], question: 'What else can you find that is blue?'),
    ShortStory(title: 'Milo Finds M', tag: 'First sounds', emoji: '🐭', colors: [Color(0xFFFFD6A5), Color(0xFFFFE8C2)], lines: ['Milo the mouse finds a mug.', 'Mmm, mug starts with the M sound.', 'Milo makes a moon with his hands.'], question: 'Can you make the M sound?'),
    ShortStory(title: 'The Sharing Acorn', tag: 'Kindness', emoji: '🌰', colors: [Color(0xFFC3E6CB), Color(0xFFE6F4D7)], lines: ['Squirrel finds one acorn.', 'A friend has none, so they share.', 'Both friends feel happy together.'], question: 'What is one kind thing you can do?'),
    ShortStory(title: 'Shapes in the Sky', tag: 'Shapes', emoji: '☁️', colors: [Color(0xFFBDE0FE), Color(0xFFDAF3FF)], lines: ['A round sun peeks through.', 'A cloud looks like a soft square.', 'What shapes can you spot?'], question: 'Can you find a round shape nearby?'),
  ],
  '4-5': [
    ShortStory(title: 'Pip and the Letter P', tag: 'Phonics', emoji: '🦊', colors: [Color(0xFFFFC6A8), Color(0xFFFFE1C5)], lines: ['Pip the fox picks a purple pear.', 'P-p-p is the sound at the start.', 'Pip puts the pear in a basket.'], question: 'Can you think of another P word?'),
    ShortStory(title: 'The Pattern Path', tag: 'Patterns', emoji: '🟡', colors: [Color(0xFFFCF6BD), Color(0xFFD0F4DE)], lines: ['Yellow leaf, green leaf, yellow leaf.', 'A little beetle follows the pattern.', 'What color comes next?'], question: 'Can you make a pattern with two colors?'),
    ShortStory(title: 'A Very Helpful Cloud', tag: 'Mini story', emoji: '☁️', colors: [Color(0xFFCDEBFF), Color(0xFFE6D5FF)], lines: ['A cloud gives a thirsty flower a drink.', 'The flower grows tall and waves hello.', 'They help each other every day.'], question: 'Who can you help today?'),
    ShortStory(title: 'The Rhyme-time Frog', tag: 'Rhyming', emoji: '🐸', colors: [Color(0xFFB8F2C2), Color(0xFFE4FFC7)], lines: ['Frog sits on a log.', 'Frog sees a dog in the fog.', 'Log, dog, fog all rhyme.'], question: 'Can you think of a word that rhymes with sun?'),
  ],
  '5-6': [
    ShortStory(title: 'Benny Builds a Bridge', tag: 'Phonics', emoji: '🦫', colors: [Color(0xFFD7C0AE), Color(0xFFFFE1B5)], lines: ['Benny the beaver builds with big blocks.', 'Buh is the first sound in builds and blocks.', 'His bridge helps a friend cross safely.'], question: 'Can you name three words that begin with B?'),
    ShortStory(title: 'The Moon’s Missing Shape', tag: 'Shapes', emoji: '🌙', colors: [Color(0xFFB6C7F7), Color(0xFFE2D5FF)], lines: ['The moon draws a circle in the sky.', 'A star adds a triangle beside it.', 'Together they make a night picture.'], question: 'How many corners does a triangle have?'),
    ShortStory(title: 'Nina’s Number Garden', tag: 'Counting', emoji: '🌷', colors: [Color(0xFFFFC6D9), Color(0xFFFFE4C8)], lines: ['Nina plants two seeds, then two more.', 'She counts: two, four, and then six.', 'Her garden grows one day at a time.'], question: 'What comes next when we count by twos after six?'),
    ShortStory(title: 'The Brave Little Question', tag: 'Mini story', emoji: '🦉', colors: [Color(0xFFC9E4CA), Color(0xFFE6F4D7)], lines: ['Ollie the owl does not know why leaves fall.', 'Ollie asks a grown-up and learns about seasons.', 'Asking questions helps us discover.'], question: 'What would you like to learn about?'),
  ],
};

class Wonder {
  const Wonder({
    required this.word,
    required this.emoji,
    required this.factForAge,
  });

  final String word;
  final String emoji;
  final Map<String, String> factForAge;
}

const dailyWonders = [
  Wonder(word: 'BUTTERFLY', emoji: '🦋', factForAge: {
    '2-3': 'A butterfly has colorful wings.',
    '3-4': 'Butterflies begin life as tiny caterpillars.',
    '4-5': 'A butterfly can taste with its feet.',
    '5-6': 'A butterfly uses a long tube called a proboscis to sip nectar.',
  }),
  Wonder(word: 'OCTOPUS', emoji: '🐙', factForAge: {
    '2-3': 'An octopus lives in the sea.',
    '3-4': 'An octopus has eight arms.',
    '4-5': 'An octopus can squeeze through small spaces.',
    '5-6': 'An octopus has three hearts and uses camouflage to hide.',
  }),
  Wonder(word: 'RAINBOW', emoji: '🌈', factForAge: {
    '2-3': 'A rainbow has many colors.',
    '3-4': 'Rainbows appear when sunlight meets raindrops.',
    '4-5': 'A rainbow has red, orange, yellow, green, blue, and violet.',
    '5-6': 'Raindrops bend and separate sunlight into rainbow colors.',
  }),
  Wonder(word: 'PENGUIN', emoji: '🐧', factForAge: {
    '2-3': 'A penguin is a bird that swims.',
    '3-4': 'Penguins use their wings like flippers.',
    '4-5': 'Penguins cannot fly, but they are wonderful swimmers.',
    '5-6': 'Penguins have waterproof feathers that help keep them warm.',
  }),
  Wonder(word: 'SUNFLOWER', emoji: '🌻', factForAge: {
    '2-3': 'A sunflower is a big yellow flower.',
    '3-4': 'Sunflowers grow from tiny seeds.',
    '4-5': 'A sunflower can grow taller than a child.',
    '5-6': 'Sunflowers make seeds that can grow into new plants.',
  }),
  Wonder(word: 'DOLPHIN', emoji: '🐬', factForAge: {
    '2-3': 'A dolphin lives in the ocean.',
    '3-4': 'Dolphins breathe air through a blowhole.',
    '4-5': 'Dolphins use clicks and whistles to communicate.',
    '5-6': 'Dolphins are mammals: they breathe air and feed milk to their babies.',
  }),
  Wonder(word: 'HONEYBEE', emoji: '🐝', factForAge: {
    '2-3': 'A bee visits flowers.',
    '3-4': 'Bees help flowers make seeds.',
    '4-5': 'Bees carry pollen from flower to flower.',
    '5-6': 'Honeybees share information about flowers with a special dance.',
  }),
];

class StoreItem {
  const StoreItem({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.price,
    required this.kind,
    this.color,
  });

  final String id;
  final String title;
  final String description;
  final String emoji;
  final int price;
  final String kind;
  final Color? color;
}

const storeItems = [
  StoreItem(id: 'avatar-bear', title: 'Bibi Bear', description: 'A cuddly new explorer avatar.', emoji: '🐻', price: 25, kind: 'avatar'),
  StoreItem(id: 'avatar-owl', title: 'Gigi Owl', description: 'A wise friend for every trail.', emoji: '🦉', price: 30, kind: 'avatar'),
  StoreItem(id: 'avatar-hero', title: 'Forest Hero', description: 'A brave, colorful hero costume.', emoji: '🦸', price: 40, kind: 'avatar'),
  StoreItem(id: 'avatar-unicorn', title: 'Dream Unicorn', description: 'A sparkly storybook character.', emoji: '🦄', price: 45, kind: 'avatar'),
  StoreItem(id: 'rainy-day-pack', title: 'Rainy Day Maker Pack', description: 'Two bonus indoor missions for every age.', emoji: '🌈', price: 35, kind: 'pack'),
  StoreItem(id: 'garden-pack', title: 'Window Garden Pack', description: 'Two gentle nature missions for every age.', emoji: '🌱', price: 35, kind: 'pack'),
  StoreItem(id: 'theme-meadow', title: 'Sunny Meadow Theme', description: 'A fresh golden meadow palette.', emoji: '🌼', price: 30, kind: 'theme', color: Color(0xFFFFF1C7)),
  StoreItem(id: 'theme-ocean', title: 'Ocean Dream Theme', description: 'A cool, splashy ocean palette.', emoji: '🐳', price: 30, kind: 'theme', color: Color(0xFFDFF4FF)),
];
