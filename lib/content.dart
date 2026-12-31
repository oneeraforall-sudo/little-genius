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
    ShortStory(title: 'Mumma’s Big Hug', tag: 'First words', emoji: '🤗', colors: [Color(0xFFFFC6D9), Color(0xFFFFE6BE)], lines: ['Mumma smiles and opens her arms.', 'A gentle hug feels warm and safe.', 'We can say, I love you.'], question: 'Can you wave to someone you love?'),
    ShortStory(title: 'Papa Says Hello', tag: 'First words', emoji: '👋', colors: [Color(0xFFBDE0FE), Color(0xFFD8F3DC)], lines: ['Papa waves hello.', 'We wave hello back.', 'Hello is a happy word.'], question: 'Can you wave hello?'),
    ShortStory(title: 'Puddle Pitter-patter', tag: 'Sounds', emoji: '🌧️', colors: [Color(0xFFA8D8EA), Color(0xFFE0F4FF)], lines: ['Rain goes pit, pat, pit.', 'We watch the drops with a grown-up.', 'Then we dry our hands together.'], question: 'Can you tap a gentle rain beat?'),
    ShortStory(title: 'Tiny Green Leaf', tag: 'Nature', emoji: '🍃', colors: [Color(0xFFB7E4C7), Color(0xFFFFF1C7)], lines: ['A green leaf wiggles in the breeze.', 'We look from a safe place.', 'The little leaf says hello.'], question: 'Can you point to something green?'),
    ShortStory(title: 'Goodnight, Little Moon', tag: 'Mini story', emoji: '🌙', colors: [Color(0xFFB7C7F7), Color(0xFFE2D5FF)], lines: ['The moon peeks into the sky.', 'A sleepy star gives a twinkle.', 'The little friends say goodnight.'], question: 'Can you make a sleepy smile?'),
    ShortStory(title: 'Clap with the Bunny', tag: 'Movement', emoji: '🐰', colors: [Color(0xFFFFD6E0), Color(0xFFE3F2FD)], lines: ['Bunny claps one time.', 'Bunny claps two times.', 'Now Bunny rests his hands.'], question: 'Can you clap one gentle time?'),
  ],
  '3-4': [
    ShortStory(title: 'The Blue Boat', tag: 'Colors', emoji: '⛵', colors: [Color(0xFFA8D8EA), Color(0xFFCDEFF2)], lines: ['A blue boat floats on a quiet pond.', 'A tiny frog waves from the shore.', 'The boat drifts home very slowly.'], question: 'What else can you find that is blue?'),
    ShortStory(title: 'Milo Finds M', tag: 'First sounds', emoji: '🐭', colors: [Color(0xFFFFD6A5), Color(0xFFFFE8C2)], lines: ['Milo the mouse finds a mug.', 'Mmm, mug starts with the M sound.', 'Milo makes a moon with his hands.'], question: 'Can you make the M sound?'),
    ShortStory(title: 'The Sharing Acorn', tag: 'Kindness', emoji: '🌰', colors: [Color(0xFFC3E6CB), Color(0xFFE6F4D7)], lines: ['Squirrel finds one acorn.', 'A friend has none, so they share.', 'Both friends feel happy together.'], question: 'What is one kind thing you can do?'),
    ShortStory(title: 'Shapes in the Sky', tag: 'Shapes', emoji: '☁️', colors: [Color(0xFFBDE0FE), Color(0xFFDAF3FF)], lines: ['A round sun peeks through.', 'A cloud looks like a soft square.', 'What shapes can you spot?'], question: 'Can you find a round shape nearby?'),
    ShortStory(title: 'Dadi’s Story Basket', tag: 'Family', emoji: '👵', colors: [Color(0xFFFFD6A5), Color(0xFFEADCF8)], lines: ['Dadi opens a basket of picture books.', 'We choose one story together.', 'Every page brings a new surprise.'], question: 'Which picture would you like to hear about?'),
    ShortStory(title: 'The Helpful Little Bee', tag: 'Nature', emoji: '🐝', colors: [Color(0xFFFFE29A), Color(0xFFD0F4DE)], lines: ['A bee visits a flower.', 'The flower shares a little nectar.', 'The bee carries pollen to another flower.'], question: 'Can you buzz like a gentle bee?'),
    ShortStory(title: 'A Hat for the Cat', tag: 'Rhyming', emoji: '🐱', colors: [Color(0xFFFFC6A8), Color(0xFFFFE7C7)], lines: ['A cat finds a hat.', 'The cat sits on a mat.', 'Hat, cat, and mat rhyme.'], question: 'Can you say hat, cat, mat?'),
    ShortStory(title: 'Three Tiny Seeds', tag: 'Counting', emoji: '🌱', colors: [Color(0xFFC3E6CB), Color(0xFFFFF1C7)], lines: ['One seed, two seeds, three seeds.', 'A grown-up helps plant them safely.', 'We give the soil a little water.'], question: 'Can you count three fingers?'),
    ShortStory(title: 'The Polite Puppy', tag: 'Good manners', emoji: '🐶', colors: [Color(0xFFFFD6A5), Color(0xFFFFE6BE)], lines: ['Puppy asks, may I have a turn?', 'A friend says yes, after me.', 'Puppy waits with a happy tail.'], question: 'Can you ask for a turn politely?'),
    ShortStory(title: 'Cloud Shapes', tag: 'Shapes', emoji: '☁️', colors: [Color(0xFFBDE0FE), Color(0xFFE4C8FF)], lines: ['A cloud looks like a circle.', 'Another cloud looks like a long boat.', 'Clouds can make many shapes.'], question: 'What shape can you imagine?'),
  ],
  '4-5': [
    ShortStory(title: 'Pip and the Letter P', tag: 'Phonics', emoji: '🦊', colors: [Color(0xFFFFC6A8), Color(0xFFFFE1C5)], lines: ['Pip the fox picks a purple pear.', 'P-p-p is the sound at the start.', 'Pip puts the pear in a basket.'], question: 'Can you think of another P word?'),
    ShortStory(title: 'The Pattern Path', tag: 'Patterns', emoji: '🟡', colors: [Color(0xFFFCF6BD), Color(0xFFD0F4DE)], lines: ['Yellow leaf, green leaf, yellow leaf.', 'A little beetle follows the pattern.', 'What color comes next?'], question: 'Can you make a pattern with two colors?'),
    ShortStory(title: 'A Very Helpful Cloud', tag: 'Mini story', emoji: '☁️', colors: [Color(0xFFCDEBFF), Color(0xFFE6D5FF)], lines: ['A cloud gives a thirsty flower a drink.', 'The flower grows tall and waves hello.', 'They help each other every day.'], question: 'Who can you help today?'),
    ShortStory(title: 'The Rhyme-time Frog', tag: 'Rhyming', emoji: '🐸', colors: [Color(0xFFB8F2C2), Color(0xFFE4FFC7)], lines: ['Frog sits on a log.', 'Frog sees a dog in the fog.', 'Log, dog, fog all rhyme.'], question: 'Can you think of a word that rhymes with sun?'),
    ShortStory(title: 'The Thank-you Kite', tag: 'Good manners', emoji: '🪁', colors: [Color(0xFFBDE0FE), Color(0xFFFFD6A5)], lines: ['A friend helps untangle a kite string.', 'Mira smiles and says, thank you.', 'They fly the kite together.'], question: 'When might you say thank you?'),
    ShortStory(title: 'The Missing Mittens', tag: 'Mini story', emoji: '🧤', colors: [Color(0xFFE2D5FF), Color(0xFFBDE0FE)], lines: ['A little fox cannot find two mittens.', 'Fox looks carefully in the basket.', 'There they are, a matching pair!'], question: 'Can you find two things that match?'),
    ShortStory(title: 'The Seed’s Surprise', tag: 'Nature', emoji: '🌱', colors: [Color(0xFFB7E4C7), Color(0xFFFFF1C7)], lines: ['A seed rests under soft soil.', 'Warm sun and water help it grow.', 'A green sprout peeks outside.'], question: 'What does a seed need to grow?'),
    ShortStory(title: 'The Sorry-and-Repair Plan', tag: 'Good manners', emoji: '🧩', colors: [Color(0xFFFFD6E0), Color(0xFFEADCF8)], lines: ['A block tower tips over by accident.', 'Sam says, I am sorry. Can I help?', 'The friends build a new tower together.'], question: 'What can you do after a mistake?'),
    ShortStory(title: 'A Map of Kind Words', tag: 'Words', emoji: '🗺️', colors: [Color(0xFFFFE6BE), Color(0xFFD0F4DE)], lines: ['Please opens a friendly door.', 'Thank you makes a kind moment shine.', 'Excuse me helps us pass gently.'], question: 'Which kind word will you use today?'),
    ShortStory(title: 'The Busy Little Ants', tag: 'Counting', emoji: '🐜', colors: [Color(0xFFFFD6A5), Color(0xFFD8F3DC)], lines: ['One ant carries a crumb.', 'Two ants make a safe path.', 'Together they count three leaves.'], question: 'Can you count from one to three?'),
  ],
  '5-6': [
    ShortStory(title: 'Benny Builds a Bridge', tag: 'Phonics', emoji: '🦫', colors: [Color(0xFFD7C0AE), Color(0xFFFFE1B5)], lines: ['Benny the beaver builds with big blocks.', 'Buh is the first sound in builds and blocks.', 'His bridge helps a friend cross safely.'], question: 'Can you name three words that begin with B?'),
    ShortStory(title: 'The Moon’s Missing Shape', tag: 'Shapes', emoji: '🌙', colors: [Color(0xFFB6C7F7), Color(0xFFE2D5FF)], lines: ['The moon draws a circle in the sky.', 'A star adds a triangle beside it.', 'Together they make a night picture.'], question: 'How many corners does a triangle have?'),
    ShortStory(title: 'Nina’s Number Garden', tag: 'Counting', emoji: '🌷', colors: [Color(0xFFFFC6D9), Color(0xFFFFE4C8)], lines: ['Nina plants two seeds, then two more.', 'She counts: two, four, and then six.', 'Her garden grows one day at a time.'], question: 'What comes next when we count by twos after six?'),
    ShortStory(title: 'The Brave Little Question', tag: 'Mini story', emoji: '🦉', colors: [Color(0xFFC9E4CA), Color(0xFFE6F4D7)], lines: ['Ollie the owl does not know why leaves fall.', 'Ollie asks a grown-up and learns about seasons.', 'Asking questions helps us discover.'], question: 'What would you like to learn about?'),
    ShortStory(title: 'The Kindness Relay', tag: 'Good manners', emoji: '🤝', colors: [Color(0xFFFFD6E0), Color(0xFFFFE6BE)], lines: ['One child shares a crayon with a friend.', 'The friend says thank you and shares a book.', 'Kindness travels from friend to friend.'], question: 'How can you pass kindness along?'),
    ShortStory(title: 'The Careful Crossing', tag: 'Safety', emoji: '🚦', colors: [Color(0xFFFFE6BE), Color(0xFFD8F3DC)], lines: ['A family reaches a street with a grown-up.', 'They stop, hold hands, and wait together.', 'The grown-up checks before they cross.'], question: 'Who helps you cross a street safely?'),
    ShortStory(title: 'The Garden’s A-B Pattern', tag: 'Patterns', emoji: '🌷', colors: [Color(0xFFFFC6D9), Color(0xFFC3E6CB)], lines: ['A flower, a leaf, then a flower.', 'The garden repeats its A-B pattern.', 'What should come next?'], question: 'Can you make an A-B pattern?'),
    ShortStory(title: 'A Note for Nana', tag: 'Writing', emoji: '💌', colors: [Color(0xFFE2D5FF), Color(0xFFFFE6BE)], lines: ['Nina draws a picture for Nana.', 'She writes a few letters with a grown-up.', 'Nana smiles at the thoughtful note.'], question: 'Who could you make a kind picture for?'),
    ShortStory(title: 'The Helpful Excuse Me', tag: 'Good manners', emoji: '🚪', colors: [Color(0xFFBDE0FE), Color(0xFFFFD6A5)], lines: ['A group is talking by the doorway.', 'Arun says, excuse me, may I come in?', 'Everyone makes room with a smile.'], question: 'How can you get someone’s attention kindly?'),
    ShortStory(title: 'The Moon’s Counting Game', tag: 'Counting', emoji: '🌙', colors: [Color(0xFFB7C7F7), Color(0xFFE2D5FF)], lines: ['The moon sees two stars, then two more.', 'It counts two, four, six bright stars.', 'The sky becomes a counting game.'], question: 'What comes after six when counting by twos?'),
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
  Wonder(word: 'VOLCANO', emoji: '🌋', factForAge: {
    '2-3': 'A volcano is a tall rocky mountain.',
    '3-4': 'Some volcanoes are quiet and some can erupt.',
    '4-5': 'Hot melted rock under the ground is called magma.',
    '5-6': 'Magma is called lava when it reaches the surface.',
  }),
  Wonder(word: 'SEA TURTLE', emoji: '🐢', factForAge: {
    '2-3': 'A sea turtle swims in the ocean.',
    '3-4': 'Sea turtles use flippers to swim.',
    '4-5': 'Sea turtles come to sandy beaches to lay eggs.',
    '5-6': 'Sea turtles are reptiles and must breathe air at the surface.',
  }),
  Wonder(word: 'RAIN', emoji: '🌧️', factForAge: {
    '2-3': 'Rain is water falling from clouds.',
    '3-4': 'Rain helps plants and trees grow.',
    '4-5': 'Clouds form when tiny water droplets gather in the air.',
    '5-6': 'Water moves through a cycle of clouds, rain, rivers, and oceans.',
  }),
  Wonder(word: 'PINEAPPLE', emoji: '🍍', factForAge: {
    '2-3': 'A pineapple is a bumpy fruit.',
    '3-4': 'A pineapple plant grows low to the ground.',
    '4-5': 'One pineapple grows from many joined berries.',
    '5-6': 'A pineapple is made of many small fruitlets joined together.',
  }),
  Wonder(word: 'CHAMELEON', emoji: '🦎', factForAge: {
    '2-3': 'A chameleon is a little lizard.',
    '3-4': 'A chameleon can look in two directions.',
    '4-5': 'A chameleon changes color to communicate and manage warmth.',
    '5-6': 'A chameleon’s special feet help it grip branches.',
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
