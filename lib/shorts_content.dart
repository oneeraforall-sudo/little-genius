const shortCategories = [
  'Toddler Words & Clapping',
  'Good & Bad Habits',
  'Animated DIY',
  'School Lessons',
  'Joyful Rhymes',
];

class KidShort {
  const KidShort({
    required this.id,
    required this.title,
    required this.hindiTitle,
    required this.category,
    required this.age,
    required this.emoji,
    required this.englishLines,
    required this.hindiLines,
    this.videoUrl = '',
    this.localVideoPath = '',
    this.visible = true,
    this.featured = false,
    this.builtIn = true,
    this.order = 0,
  });

  final String id;
  final String title;
  final String hindiTitle;
  final String category;
  final String age;
  final String emoji;
  final List<String> englishLines;
  final List<String> hindiLines;
  final String videoUrl;
  final String localVideoPath;
  final bool visible;
  final bool featured;
  final bool builtIn;
  final int order;

  bool get hasVideo => videoUrl.isNotEmpty || localVideoPath.isNotEmpty;

  KidShort copyWith({
    String? title,
    String? hindiTitle,
    String? category,
    String? age,
    String? emoji,
    List<String>? englishLines,
    List<String>? hindiLines,
    String? videoUrl,
    String? localVideoPath,
    bool? visible,
    bool? featured,
    bool? builtIn,
    int? order,
  }) =>
      KidShort(
        id: id,
        title: title ?? this.title,
        hindiTitle: hindiTitle ?? this.hindiTitle,
        category: category ?? this.category,
        age: age ?? this.age,
        emoji: emoji ?? this.emoji,
        englishLines: englishLines ?? this.englishLines,
        hindiLines: hindiLines ?? this.hindiLines,
        videoUrl: videoUrl ?? this.videoUrl,
        localVideoPath: localVideoPath ?? this.localVideoPath,
        visible: visible ?? this.visible,
        featured: featured ?? this.featured,
        builtIn: builtIn ?? this.builtIn,
        order: order ?? this.order,
      );

  Map<String, Object> toJson() => {
        'id': id,
        'title': title,
        'hindiTitle': hindiTitle,
        'category': category,
        'age': age,
        'emoji': emoji,
        'englishLines': englishLines,
        'hindiLines': hindiLines,
        'videoUrl': videoUrl,
        'localVideoPath': localVideoPath,
        'visible': visible,
        'featured': featured,
        'builtIn': builtIn,
        'order': order,
      };

  factory KidShort.fromJson(Map<String, dynamic> json) {
    final englishLines = json['englishLines'];
    final hindiLines = json['hindiLines'];
    final videoUrl = json['videoUrl'];
    final parsedVideoUrl =
        videoUrl is String && videoUrl.isNotEmpty ? Uri.tryParse(videoUrl) : null;
    const categories = shortCategories;
    if (json['id'] is! String ||
        json['title'] is! String ||
        (json['hindiTitle'] != null && json['hindiTitle'] is! String) ||
        json['category'] is! String ||
        !categories.contains(json['category']) ||
        json['age'] is! String ||
        !const {'2-3', '3-4', '4-5', '5-6', 'All Ages'}.contains(json['age']) ||
        (json['emoji'] != null && json['emoji'] is! String) ||
        (json['videoUrl'] != null && json['videoUrl'] is! String) ||
        (videoUrl is String &&
            videoUrl.isNotEmpty &&
            (parsedVideoUrl == null ||
                parsedVideoUrl.scheme.toLowerCase() != 'https' ||
                parsedVideoUrl.host.isEmpty)) ||
        (json['localVideoPath'] != null && json['localVideoPath'] is! String) ||
        (json['visible'] != null && json['visible'] is! bool) ||
        (json['featured'] != null && json['featured'] is! bool) ||
        (json['builtIn'] != null && json['builtIn'] is! bool) ||
        (json['order'] != null && json['order'] is! int) ||
        englishLines is! List ||
        englishLines.isEmpty ||
        englishLines.any((line) => line is! String) ||
        hindiLines is! List ||
        hindiLines.isEmpty ||
        hindiLines.any((line) => line is! String)) {
      throw const FormatException('The backup contains an invalid Kids Short.');
    }
    return KidShort(
      id: json['id'] as String,
      title: json['title'] as String,
      hindiTitle: json['hindiTitle'] as String? ?? '',
      category: json['category'] as String,
      age: json['age'] as String,
      emoji: json['emoji'] as String? ?? '🌟',
      englishLines: englishLines.cast<String>(),
      hindiLines: hindiLines.cast<String>(),
      videoUrl: json['videoUrl'] as String? ?? '',
      localVideoPath: json['localVideoPath'] as String? ?? '',
      visible: json['visible'] as bool? ?? true,
      featured: json['featured'] as bool? ?? false,
      builtIn: json['builtIn'] as bool? ?? false,
      order: json['order'] as int? ?? 0,
    );
  }
}

const builtInKidShorts = <KidShort>[
  KidShort(
    id: 'word-mummy',
    title: 'Mummy Says Hello',
    hindiTitle: 'मम्मा कहती हैं नमस्ते',
    category: 'Toddler Words & Clapping',
    age: '2-3',
    emoji: '👩',
    englishLines: ['Mummy smiles and waves.', 'Say Mummy: मम्मा!', 'Hello, Mummy!'],
    hindiLines: ['मम्मा मुस्कुराकर हाथ हिलाती हैं।', 'बोलो मम्मा!', 'नमस्ते मम्मा!'],
  ),
  KidShort(
    id: 'word-papa',
    title: 'Papa Waves Hello',
    hindiTitle: 'पापा हाथ हिलाते हैं',
    category: 'Toddler Words & Clapping',
    age: '2-3',
    emoji: '👨',
    englishLines: ['Papa waves hello.', 'Say Papa: पापा!', 'Wave back to Papa!'],
    hindiLines: ['पापा नमस्ते कहते हैं।', 'बोलो पापा!', 'पापा को हाथ हिलाओ!'],
  ),
  KidShort(
    id: 'word-dada',
    title: 'Dada’s Big Smile',
    hindiTitle: 'दादा की प्यारी मुस्कान',
    category: 'Toddler Words & Clapping',
    age: '2-3',
    emoji: '👴',
    englishLines: ['Dada has a warm smile.', 'Say Dada: दादा!', 'Dada waves to you.'],
    hindiLines: ['दादा प्यार से मुस्कुराते हैं।', 'बोलो दादा!', 'दादा को नमस्ते करो।'],
  ),
  KidShort(
    id: 'word-dadi',
    title: 'Dadi’s Storytime',
    hindiTitle: 'दादी की कहानी',
    category: 'Toddler Words & Clapping',
    age: '3-4',
    emoji: '👵',
    englishLines: ['Dadi opens a storybook.', 'Say Dadi: दादी!', 'Let’s read together.'],
    hindiLines: ['दादी कहानी की किताब खोलती हैं।', 'बोलो दादी!', 'चलो साथ पढ़ें।'],
  ),
  KidShort(
    id: 'word-nana',
    title: 'Nana Says Namaste',
    hindiTitle: 'नाना कहते हैं नमस्ते',
    category: 'Toddler Words & Clapping',
    age: '3-4',
    emoji: '👴',
    englishLines: ['Nana joins the game.', 'Say Nana: नाना!', 'Namaste, Nana!'],
    hindiLines: ['नाना खेल में शामिल होते हैं।', 'बोलो नाना!', 'नमस्ते नाना!'],
  ),
  KidShort(
    id: 'word-nani',
    title: 'Nani’s Happy Wave',
    hindiTitle: 'नानी का प्यारा हाथ',
    category: 'Toddler Words & Clapping',
    age: '3-4',
    emoji: '👵',
    englishLines: ['Nani gives a happy wave.', 'Say Nani: नानी!', 'Wave hello together.'],
    hindiLines: ['नानी खुशी से हाथ हिलाती हैं।', 'बोलो नानी!', 'मिलकर नमस्ते करो।'],
  ),
  KidShort(
    id: 'habit-brushing',
    title: 'Brush for a Bright Smile',
    hindiTitle: 'चमकती मुस्कान के लिए ब्रश',
    category: 'Good & Bad Habits',
    age: '3-4',
    emoji: '🪥',
    englishLines: ['Brush gently in the morning.', 'Brush again before bedtime.', 'A grown-up helps keep teeth clean.'],
    hindiLines: ['सुबह धीरे-धीरे ब्रश करो।', 'सोने से पहले फिर ब्रश करो।', 'बड़े की मदद से दाँत साफ़ रखो।'],
  ),
  KidShort(
    id: 'habit-washing',
    title: 'Wash Hands Before Eating',
    hindiTitle: 'खाने से पहले हाथ धोएँ',
    category: 'Good & Bad Habits',
    age: '3-4',
    emoji: '🧼',
    englishLines: ['Wet your hands with clean water.', 'Use soap and rub your hands.', 'Rinse, dry, and enjoy your meal.'],
    hindiLines: ['साफ़ पानी से हाथ गीले करो।', 'साबुन लगाकर हाथ रगड़ो।', 'धोकर सुखाओ, फिर खाना खाओ।'],
  ),
  KidShort(
    id: 'habit-sharing',
    title: 'Sharing Makes Two Smiles',
    hindiTitle: 'बाँटने से दो मुस्कानें',
    category: 'Good & Bad Habits',
    age: '4-5',
    emoji: '🧸',
    englishLines: ['Ask for a turn instead of grabbing.', 'Share the toy when your friend is ready.', 'Now both friends can play.'],
    hindiLines: ['छीनने के बजाय अपनी बारी माँगो।', 'दोस्त तैयार हो तो खिलौना बाँटो।', 'अब दोनों दोस्त खेल सकते हैं।'],
  ),
  KidShort(
    id: 'habit-kind-words',
    title: 'Good Morning, Thank You, Sorry',
    hindiTitle: 'सुप्रभात, धन्यवाद, माफ़ कीजिए',
    category: 'Good & Bad Habits',
    age: '4-5',
    emoji: '💬',
    englishLines: ['Say Good morning when you meet.', 'Say Thank you when someone helps.', 'Say Sorry, then help make it right.'],
    hindiLines: ['मिलते समय सुप्रभात कहो।', 'मदद मिलने पर धन्यवाद कहो।', 'माफ़ी माँगो और सुधार में मदद करो।'],
  ),
  KidShort(
    id: 'habit-bin',
    title: 'Trash Goes in the Bin',
    hindiTitle: 'कूड़ा कूड़ेदान में डालें',
    category: 'Good & Bad Habits',
    age: '5-6',
    emoji: '🗑️',
    englishLines: ['A wrapper belongs in the bin.', 'Keep our classroom and park tidy.', 'Great job caring for our world!'],
    hindiLines: ['रैपर कूड़ेदान में डालो।', 'कक्षा और पार्क साफ़ रखो।', 'दुनिया का ध्यान रखने के लिए शाबाश!'],
  ),
  KidShort(
    id: 'diy-boat',
    title: 'Fold a Paper Water Boat',
    hindiTitle: 'कागज़ की नाव बनाओ',
    category: 'Animated DIY',
    age: '4-5',
    emoji: '⛵',
    englishLines: ['Fold a sheet in half with a grown-up.', 'Fold the top corners into a triangle.', 'Open the shape, then float your paper boat.'],
    hindiLines: ['बड़े के साथ कागज़ को आधा मोड़ो।', 'ऊपरी कोनों को मोड़कर त्रिकोण बनाओ।', 'खोलो और कागज़ की नाव तैराओ।'],
  ),
  KidShort(
    id: 'diy-airplane',
    title: 'Make a Paper Airplane',
    hindiTitle: 'कागज़ का हवाई जहाज़',
    category: 'Animated DIY',
    age: '4-5',
    emoji: '✈️',
    englishLines: ['Fold the paper lengthwise.', 'Fold both sides in to make a nose.', 'Add wings and fly it in a clear space.'],
    hindiLines: ['कागज़ को लंबाई में मोड़ो।', 'दोनों किनारे मोड़कर आगे की नोक बनाओ।', 'पंख बनाओ और खुली जगह में उड़ाओ।'],
  ),
  KidShort(
    id: 'diy-block-tower',
    title: 'Build a Block Tower',
    hindiTitle: 'ब्लॉक का टावर बनाओ',
    category: 'Animated DIY',
    age: '3-4',
    emoji: '🧱',
    englishLines: ['Place one big block on the floor.', 'Stack two blocks carefully on top.', 'Count your tower and give it a gentle wave.'],
    hindiLines: ['फ़र्श पर एक बड़ा ब्लॉक रखो।', 'ध्यान से ऊपर दो ब्लॉक लगाओ।', 'टावर गिनो और धीरे से हाथ हिलाओ।'],
  ),
  KidShort(
    id: 'diy-colors',
    title: 'Mix Two Colors',
    hindiTitle: 'दो रंग मिलाओ',
    category: 'Animated DIY',
    age: '5-6',
    emoji: '🎨',
    englishLines: ['Ask a grown-up for washable paint.', 'Mix a little blue and yellow.', 'Look, green appears!'],
    hindiLines: ['बड़े से धोने वाला रंग माँगो।', 'थोड़ा नीला और पीला मिलाओ।', 'देखो, हरा रंग बन गया!'],
  ),
  KidShort(
    id: 'diy-paper-flower',
    title: 'Fold a Paper Flower',
    hindiTitle: 'कागज़ का फूल बनाओ',
    category: 'Animated DIY',
    age: '5-6',
    emoji: '🌸',
    englishLines: ['Choose bright paper with a grown-up.', 'Fold and round the corners safely.', 'Open each layer to see a flower.'],
    hindiLines: ['बड़े के साथ रंगीन कागज़ चुनो।', 'मोड़ो और कोनों को गोल करो।', 'परतें खोलो और फूल देखो।'],
  ),
  KidShort(
    id: 'school-swar',
    title: 'Hindi Swar: अ से अनार',
    hindiTitle: 'अ से अनार',
    category: 'School Lessons',
    age: '3-4',
    emoji: '🍎',
    englishLines: ['This is the Hindi sound अ.', 'अ से अनार, a pomegranate!', 'Say अ, अनार with me.'],
    hindiLines: ['यह हिंदी का स्वर अ है।', 'अ से अनार!', 'मेरे साथ बोलो अ, अनार।'],
  ),
  KidShort(
    id: 'school-vyanjan',
    title: 'Hindi Vyanjan: क से कबूतर',
    hindiTitle: 'क से कबूतर',
    category: 'School Lessons',
    age: '4-5',
    emoji: '🕊️',
    englishLines: ['Listen for the sound क.', 'क से कबूतर, a pigeon!', 'Can you say क?'],
    hindiLines: ['क की आवाज़ सुनो।', 'क से कबूतर!', 'क्या तुम क बोल सकते हो?'],
  ),
  KidShort(
    id: 'school-abc',
    title: 'ABC Phonics: A Says Ah',
    hindiTitle: 'अंग्रेज़ी अक्षर A',
    category: 'School Lessons',
    age: '3-4',
    emoji: '🐜',
    englishLines: ['A is for ant.', 'A says ah in ant.', 'Let’s say A, ant!'],
    hindiLines: ['A से ant, यानी चींटी।', 'Ant में A की आवाज़ अह है।', 'बोलो A, ant!'],
  ),
  KidShort(
    id: 'school-count',
    title: 'Count from One to Ten',
    hindiTitle: 'एक से दस तक गिनती',
    category: 'School Lessons',
    age: '4-5',
    emoji: '🔢',
    englishLines: ['One, two, three, four, five.', 'Six, seven, eight, nine, ten.', 'Count along and clap at ten!'],
    hindiLines: ['एक, दो, तीन, चार, पाँच।', 'छह, सात, आठ, नौ, दस।', 'साथ गिनो और दस पर ताली बजाओ!'],
  ),
  KidShort(
    id: 'school-shapes',
    title: 'Shapes and Colors',
    hindiTitle: 'आकार और रंग',
    category: 'School Lessons',
    age: '5-6',
    emoji: '🔺',
    englishLines: ['A red circle has no corners.', 'A blue square has four corners.', 'A yellow triangle has three sides.'],
    hindiLines: ['लाल गोले का कोई कोना नहीं।', 'नीले वर्ग के चार कोने हैं।', 'पीले त्रिकोण की तीन भुजाएँ हैं।'],
  ),
  KidShort(
    id: 'rhyme-happy',
    title: 'Happy Hands Clap Along',
    hindiTitle: 'खुश होकर ताली बजाओ',
    category: 'Joyful Rhymes',
    age: '2-3',
    emoji: '👏',
    englishLines: ['If you feel happy, clap your hands.', 'Clap softly: one, two!', 'Now smile and rest your hands.'],
    hindiLines: ['खुश हो तो ताली बजाओ।', 'धीरे ताली: एक, दो!', 'मुस्कुराओ और हाथ आराम दो।'],
  ),
  KidShort(
    id: 'rhyme-chubby-cheeks',
    title: 'Chubby Cheeks, Gentle Smile',
    hindiTitle: 'गोल-मटोल गाल',
    category: 'Joyful Rhymes',
    age: '3-4',
    emoji: '😊',
    englishLines: ['Chubby cheeks and a gentle smile.', 'Wiggle your fingers for a little while.', 'Wave hello, then blow a kiss.'],
    hindiLines: ['गोल-मटोल गाल और प्यारी मुस्कान।', 'थोड़ी देर उँगलियाँ हिलाओ।', 'हाथ हिलाओ और प्यार भेजो।'],
  ),
  KidShort(
    id: 'rhyme-twinkle',
    title: 'Twinkle, Little Star',
    hindiTitle: 'टिमटिमाता छोटा तारा',
    category: 'Joyful Rhymes',
    age: '3-4',
    emoji: '⭐',
    englishLines: ['A little star shines in the sky.', 'Twinkle your fingers way up high.', 'Good night, little star.'],
    hindiLines: ['आसमान में छोटा तारा चमकता है।', 'ऊपर उँगलियाँ टिमटिमाओ।', 'शुभ रात्रि, छोटे तारे।'],
  ),
  KidShort(
    id: 'rhyme-mascot-clap',
    title: 'Clap with the Mascot',
    hindiTitle: 'मास्कॉट के साथ ताली',
    category: 'Joyful Rhymes',
    age: '2-3',
    emoji: '🦊',
    englishLines: ['Pip claps once: clap!', 'Pip claps twice: clap, clap!', 'Your turn to clap along!'],
    hindiLines: ['पिप एक ताली बजाता है।', 'पिप दो तालियाँ बजाता है।', 'अब तुम्हारी बारी!'],
  ),
  KidShort(
    id: 'rhyme-rhythm',
    title: 'Copy the Happy Rhythm',
    hindiTitle: 'खुश ताल की नकल करो',
    category: 'Joyful Rhymes',
    age: '4-5',
    emoji: '🥁',
    englishLines: ['Tap, tap, clap your hands.', 'Pause and listen to the band.', 'Tap once more, hooray!'],
    hindiLines: ['टप, टप, ताली बजाओ।', 'रुको और धुन सुनो।', 'एक बार फिर, वाह!'],
  ),
  KidShort(
    id: 'habit-fruit',
    title: 'Fruit Gives Us Colorful Energy',
    hindiTitle: 'फल देते हैं रंगीन ऊर्जा',
    category: 'Good & Bad Habits',
    age: '5-6',
    emoji: '🍊',
    englishLines: ['Wash fruit with a grown-up.', 'Choose a colorful fruit snack.', 'Healthy choices help us grow.'],
    hindiLines: ['बड़े के साथ फल धोओ।', 'रंगीन फल का नाश्ता चुनो।', 'सेहतमंद खाना बढ़ने में मदद करता है।'],
  ),
  KidShort(
    id: 'school-animals',
    title: 'Animals and Our Solar System',
    hindiTitle: 'जानवर और सौरमंडल',
    category: 'School Lessons',
    age: '5-6',
    emoji: '🪐',
    englishLines: ['Earth is our home planet.', 'The Sun is a star, not a planet.', 'Animals live in many Earth habitats.'],
    hindiLines: ['पृथ्वी हमारा घर है।', 'सूरज एक तारा है, ग्रह नहीं।', 'जानवर पृथ्वी के कई स्थानों पर रहते हैं।'],
  ),
];
