import 'package:flutter/material.dart';
import '../../data/models/adventure_zone.dart';
import '../../data/models/alphabet_item.dart';
import '../../data/models/animal_item.dart';
import '../../data/models/color_shape_item.dart';
import '../../data/models/hindi_item.dart';
import '../../data/models/learning_category.dart';
import '../../data/models/number_item.dart';
import '../../data/models/reward_badge.dart';
import '../theme/app_colors.dart';

class ExplorerLessonCard {
  final String title;
  final String subtitle;
  final String emoji;
  final String spokenText;
  final String funFact;
  final Color color;

  const ExplorerLessonCard({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.spokenText,
    required this.funFact,
    required this.color,
  });
}

class ExplorerQuizQuestion {
  final String prompt;
  final String emojiHint;
  final List<String> options;
  final int correctIndex;

  const ExplorerQuizQuestion({
    required this.prompt,
    required this.emojiHint,
    required this.options,
    required this.correctIndex,
  });
}

class ExplorerTopicData {
  final String id;
  final String title;
  final String subtitle;
  final String mascotId;
  final Color themeColor;
  final List<ExplorerLessonCard> cards;
  final List<ExplorerQuizQuestion> quiz;

  const ExplorerTopicData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.mascotId,
    required this.themeColor,
    required this.cards,
    required this.quiz,
  });
}

class LearningContentData {
  LearningContentData._();

  // 18 Learning Categories
  static const List<LearningCategory> homeCategories = [
    LearningCategory(
      id: 'alphabet',
      title: 'ABC Alphabet',
      subtitle: 'A–Z Cards, Tracing & Quiz',
      emoji: '🔤',
      route: '/alphabet',
      startColor: AppColors.jungleGreen,
      endColor: AppColors.jungleGreenDeep,
      shadowColor: AppColors.deepForest,
      badgeText: 'A–Z',
    ),
    LearningCategory(
      id: 'numbers',
      title: 'Numbers & Counting',
      subtitle: '1–100, Add & Subtract',
      emoji: '🔢',
      route: '/numbers',
      startColor: AppColors.coralOrange,
      endColor: AppColors.tangerine,
      shadowColor: AppColors.burntOrange,
      badgeText: '1–100',
    ),
    LearningCategory(
      id: 'hindi',
      title: 'Hindi (हिन्दी)',
      subtitle: 'स्वर, व्यंजन, गिनती व आवाज़',
      emoji: '🪔',
      route: '/hindi',
      startColor: AppColors.indigoBright,
      endColor: AppColors.indigoDark,
      shadowColor: AppColors.indigoDeep,
      badgeText: 'अ–ज्ञ',
    ),
    LearningCategory(
      id: 'colors',
      title: 'Colors',
      subtitle: '10 Bright Colors & Games',
      emoji: '🎨',
      route: '/colors-shapes?tab=0',
      startColor: AppColors.berryPink,
      endColor: AppColors.berryPinkDark,
      shadowColor: AppColors.berryPinkDeep,
      badgeText: '10 Colors',
    ),
    LearningCategory(
      id: 'shapes',
      title: 'Shapes',
      subtitle: 'Match & Sort 8 Shapes',
      emoji: '⭐',
      route: '/colors-shapes?tab=1',
      startColor: AppColors.skyBlue,
      endColor: AppColors.skyBlueDark,
      shadowColor: AppColors.skyBlueDeep,
      badgeText: '8 Shapes',
    ),
    LearningCategory(
      id: 'animals',
      title: 'Animals',
      subtitle: 'Wild, Sea, Farm & Sounds',
      emoji: '🦁',
      route: '/animals',
      startColor: AppColors.sunshineYellow,
      endColor: AppColors.amberGold,
      shadowColor: AppColors.amberGoldDark,
      badgeText: 'Sounds',
    ),
    LearningCategory(
      id: 'fruits_vegetables',
      title: 'Fruits & Vegetables',
      subtitle: 'Yummy Healthy Garden',
      emoji: '🍓',
      route: '/explore/fruits_vegetables',
      startColor: AppColors.strawberryRed,
      endColor: AppColors.rubyRed,
      shadowColor: AppColors.rubyRedDark,
      badgeText: 'Fresh',
    ),
    LearningCategory(
      id: 'birds',
      title: 'Birds',
      subtitle: 'Feathered Jungle Friends',
      emoji: '🦜',
      route: '/animals?group=birds',
      startColor: AppColors.aquaTeal,
      endColor: AppColors.aquaTealDark,
      shadowColor: AppColors.aquaTealDeep,
      badgeText: 'Fly!',
    ),
    LearningCategory(
      id: 'body_parts',
      title: 'Body Parts',
      subtitle: 'Head, Shoulders & Toes',
      emoji: '🖐️',
      route: '/explore/body_parts',
      startColor: AppColors.orchidPurple,
      endColor: AppColors.orchidPurpleDark,
      shadowColor: AppColors.orchidPurpleDeep,
      badgeText: 'Me!',
    ),
    LearningCategory(
      id: 'vehicles',
      title: 'Vehicles',
      subtitle: 'Zoom Cars, Trains & Rockets',
      emoji: '🚂',
      route: '/explore/vehicles',
      startColor: AppColors.cyanBright,
      endColor: AppColors.cyanMid,
      shadowColor: AppColors.cyanDark,
      badgeText: 'Vroom!',
    ),
    LearningCategory(
      id: 'basic_words',
      title: 'Basic Words',
      subtitle: 'First Reading Adventures',
      emoji: '📖',
      route: '/explore/basic_words',
      startColor: AppColors.indigoBright,
      endColor: AppColors.indigoDark,
      shadowColor: AppColors.indigoDeep,
      badgeText: 'Read',
    ),
    LearningCategory(
      id: 'phonics',
      title: 'Phonics',
      subtitle: 'Letter Sounds & Blends',
      emoji: '🔊',
      route: '/explore/phonics',
      startColor: AppColors.emeraldMint,
      endColor: AppColors.emeraldMintDark,
      shadowColor: AppColors.emeraldMintDeep,
      badgeText: 'Listen',
    ),
    LearningCategory(
      id: 'rhymes',
      title: 'Rhymes & Poems',
      subtitle: 'Sing-Along Jungle Tunes',
      emoji: '🎵',
      route: '/explore/rhymes',
      startColor: AppColors.rosePink,
      endColor: AppColors.magentaPink,
      shadowColor: AppColors.magentaPinkDark,
      badgeText: 'Sing',
    ),
    LearningCategory(
      id: 'general_knowledge',
      title: 'General Knowledge',
      subtitle: 'Wonders of Our World',
      emoji: '🌍',
      route: '/explore/general_knowledge',
      startColor: AppColors.seafoam,
      endColor: AppColors.emeraldMint,
      shadowColor: AppColors.seafoamDark,
      badgeText: 'World',
    ),
    LearningCategory(
      id: 'basic_science',
      title: 'Basic Science',
      subtitle: 'Space, Plants & Weather',
      emoji: '🔭',
      route: '/explore/basic_science',
      startColor: AppColors.pastelCyan,
      endColor: AppColors.royalBlue,
      shadowColor: AppColors.royalBlueDark,
      badgeText: 'Lab',
    ),
    LearningCategory(
      id: 'drawing',
      title: 'Drawing & Creativity',
      subtitle: 'Jungle Art & Stamp Studio',
      emoji: '🖍️',
      route: '/drawing',
      startColor: AppColors.mangoOrange,
      endColor: AppColors.mangoOrangeMid,
      shadowColor: AppColors.mangoOrangeDark,
      badgeText: 'Create',
    ),
    LearningCategory(
      id: 'memory_games',
      title: 'Memory Games',
      subtitle: 'Flip & Match Cards',
      emoji: '🃏',
      route: '/mini-games/play/memory_card',
      startColor: AppColors.lavenderSoft,
      endColor: AppColors.indigoBright,
      shadowColor: AppColors.indigoShadow,
      badgeText: 'Play',
    ),
    LearningCategory(
      id: 'puzzles',
      title: 'Puzzles',
      subtitle: 'Drag & Drop Jungle Puzzles',
      emoji: '🧩',
      route: '/mini-games/play/drag_puzzle',
      startColor: AppColors.jungleGreen,
      endColor: AppColors.deepForest,
      shadowColor: AppColors.deepForestDark,
      badgeText: 'Solve',
    ),
  ];

  // A to Z Alphabet Items
  static const List<AlphabetItem> alphabetItems = [
    AlphabetItem(letter: 'A', word: 'Apple', emoji: '🍎', phonetic: '/æ/ as in Apple', funFact: 'Apples float in water because they are 25% air!', cardColor: AppColors.coralRed),
    AlphabetItem(letter: 'B', word: 'Ball', emoji: '⚽', phonetic: '/b/ as in Ball', funFact: 'Bouncing a ball helps build super hand-eye coordination!', cardColor: AppColors.skyBlue),
    AlphabetItem(letter: 'C', word: 'Cat', emoji: '🐱', phonetic: '/k/ as in Cat', funFact: 'Cats can make over 100 different cute sounds!', cardColor: AppColors.coralOrange),
    AlphabetItem(letter: 'D', word: 'Dog', emoji: '🐶', phonetic: '/d/ as in Dog', funFact: 'A dog’s nose print is as unique as your fingerprint!', cardColor: AppColors.jungleGreen),
    AlphabetItem(letter: 'E', word: 'Elephant', emoji: '🐘', phonetic: '/ɛ/ as in Elephant', funFact: 'Elephants use their trunks like a snorkel when swimming!', cardColor: AppColors.orchidPurple),
    AlphabetItem(letter: 'F', word: 'Frog', emoji: '🐸', phonetic: '/f/ as in Frog', funFact: 'Frogs drink water right through their skin!', cardColor: AppColors.cloverGreen),
    AlphabetItem(letter: 'G', word: 'Giraffe', emoji: '🦒', phonetic: '/dʒ/ as in Giraffe', funFact: 'Giraffes have super long purple tongues!', cardColor: AppColors.amberGold),
    AlphabetItem(letter: 'H', word: 'Hat', emoji: '👒', phonetic: '/h/ as in Hat', funFact: 'A sunny jungle hat keeps your head cool on adventures!', cardColor: AppColors.magentaPink),
    AlphabetItem(letter: 'I', word: 'Igloo', emoji: '🧊', phonetic: '/ɪ/ as in Igloo', funFact: 'Igloos keep people warm inside even in snowy places!', cardColor: AppColors.cyanIce),
    AlphabetItem(letter: 'J', word: 'Jellyfish', emoji: '🪼', phonetic: '/dʒ/ as in Jellyfish', funFact: 'Some jellyfish glow like colorful lanterns in the dark ocean!', cardColor: AppColors.indigoBright),
    AlphabetItem(letter: 'K', word: 'Kite', emoji: '🪁', phonetic: '/k/ as in Kite', funFact: 'Kites ride the wind high up into the sky!', cardColor: AppColors.strawberryRed),
    AlphabetItem(letter: 'L', word: 'Lion', emoji: '🦁', phonetic: '/l/ as in Lion', funFact: 'Leo the Lion’s roar can be heard miles away!', cardColor: AppColors.mangoOrange),
    AlphabetItem(letter: 'M', word: 'Monkey', emoji: '🐵', phonetic: '/m/ as in Monkey', funFact: 'Monkeys love swinging from jungle vines with their tails!', cardColor: AppColors.siennaBrown),
    AlphabetItem(letter: 'N', word: 'Nest', emoji: '🪺', phonetic: '/n/ as in Nest', funFact: 'Birds weave twigs and leaves to make cozy nests!', cardColor: AppColors.jungleGreen),
    AlphabetItem(letter: 'O', word: 'Owl', emoji: '🦉', phonetic: '/aʊ/ as in Owl', funFact: 'Owls can turn their heads almost all the way around!', cardColor: AppColors.violetPurple),
    AlphabetItem(letter: 'P', word: 'Parrot', emoji: '🦜', phonetic: '/p/ as in Parrot', funFact: 'Parrots can mimic words and sing happy tunes!', cardColor: AppColors.emeraldMint),
    AlphabetItem(letter: 'Q', word: 'Queen', emoji: '👑', phonetic: '/kw/ as in Queen', funFact: 'Q almost always teams up with its best friend U!', cardColor: AppColors.marigold),
    AlphabetItem(letter: 'R', word: 'Rainbow', emoji: '🌈', phonetic: '/r/ as in Rainbow', funFact: 'Rainbows appear when sunlight shines through raindrops!', cardColor: AppColors.berryPink),
    AlphabetItem(letter: 'S', word: 'Sun', emoji: '☀️', phonetic: '/s/ as in Sun', funFact: 'The Sun helps every tree and flower in the jungle grow!', cardColor: AppColors.tangerineBright),
    AlphabetItem(letter: 'T', word: 'Turtle', emoji: '🐢', phonetic: '/t/ as in Turtle', funFact: 'Turtles carry their cozy homes right on their backs!', cardColor: AppColors.aquaTeal),
    AlphabetItem(letter: 'U', word: 'Umbrella', emoji: '☂️', phonetic: '/ʌ/ as in Umbrella', funFact: 'An umbrella keeps you dry in tropical rain showers!', cardColor: AppColors.skyBlue),
    AlphabetItem(letter: 'V', word: 'Volcano', emoji: '🌋', phonetic: '/v/ as in Volcano', funFact: 'Volcanoes are mountains that reach deep inside the Earth!', cardColor: AppColors.terracotta),
    AlphabetItem(letter: 'W', word: 'Whale', emoji: '🐳', phonetic: '/w/ as in Whale', funFact: 'Blue whales are the biggest gentle giants in the ocean!', cardColor: AppColors.royalBlue),
    AlphabetItem(letter: 'X', word: 'Xylophone', emoji: '🎶', phonetic: '/z/ as in Xylophone', funFact: 'Tap xylophone bars to play happy rainbow music!', cardColor: AppColors.orchidPurple),
    AlphabetItem(letter: 'Y', word: 'Yak', emoji: '🦬', phonetic: '/j/ as in Yak', funFact: 'Yaks have super fluffy coats to stay warm on high mountains!', cardColor: AppColors.pumpkinOrange),
    AlphabetItem(letter: 'Z', word: 'Zebra', emoji: '🦓', phonetic: '/z/ as in Zebra', funFact: 'Every zebra has its very own special stripe pattern!', cardColor: AppColors.charcoal),
  ];

  // Numbers 1 - 100
  static NumberItem getNumberItem(int n) {
    const emojis = ['🍎', '🍌', '🍓', '🌟', '🦋', '🐸', '🍊', '🎈', '🐝', '🍉'];
    return NumberItem(
      value: n,
      word: numberToWords(n),
      countingEmoji: emojis[(n - 1) % emojis.length],
      rhymeTip: n <= 10
          ? 'Count $n friendly ${emojis[(n - 1) % emojis.length]} together!'
          : 'Great job exploring number $n on Number Mountain!',
    );
  }

  static String numberToWords(int n) {
    const ones = [
      'Zero', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine',
      'Ten', 'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen',
      'Seventeen', 'Eighteen', 'Nineteen',
    ];
    const tens = [
      '', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety',
    ];
    if (n < 20) return ones[n];
    if (n == 100) return 'One Hundred';
    final t = n ~/ 10;
    final o = n % 10;
    return o == 0 ? tens[t] : '${tens[t]}-${ones[o]}';
  }

  // 10 Colors
  static const List<ColorLearningItem> colorsList = [
    ColorLearningItem(name: 'Red', color: AppColors.crimsonRed, darkShade: AppColors.crimsonRedDark, exampleObject: 'Strawberry', exampleEmoji: '🍓', funDescription: 'Bright like a juicy jungle berry!'),
    ColorLearningItem(name: 'Blue', color: AppColors.skyBlue, darkShade: AppColors.skyBlueDark, exampleObject: 'Ocean Wave', exampleEmoji: '🐳', funDescription: 'Cool like the sparkling waterfall!'),
    ColorLearningItem(name: 'Green', color: AppColors.jungleGreen, darkShade: AppColors.deepForest, exampleObject: 'Jungle Leaf', exampleEmoji: '🌿', funDescription: 'Fresh like tall jungle trees!'),
    ColorLearningItem(name: 'Yellow', color: AppColors.sunshineYellow, darkShade: AppColors.sunshineYellowDark, exampleObject: 'Sunshine', exampleEmoji: '🌞', funDescription: 'Warm like the golden morning sun!'),
    ColorLearningItem(name: 'Orange', color: AppColors.coralOrange, darkShade: AppColors.coralOrangeDark, exampleObject: 'Tiger Cub', exampleEmoji: '🍊', funDescription: 'Playful like sweet tangerines!'),
    ColorLearningItem(name: 'Pink', color: AppColors.berryPink, darkShade: AppColors.berryPinkDark, exampleObject: 'Flamingo', exampleEmoji: '🦩', funDescription: 'Cheerful like blooming jungle flowers!'),
    ColorLearningItem(name: 'Purple', color: AppColors.orchidPurple, darkShade: AppColors.orchidPurpleDark, exampleObject: 'Grapes', exampleEmoji: '🍇', funDescription: 'Magical like twilight jungle skies!'),
    ColorLearningItem(name: 'Black', color: AppColors.charcoal, darkShade: AppColors.obsidian, exampleObject: 'Panther', exampleEmoji: '🐈‍⬛', funDescription: 'Cozy like a starry night sky!'),
    ColorLearningItem(name: 'White', color: AppColors.offWhite, darkShade: AppColors.cloudGrey, exampleObject: 'Fluffy Cloud', exampleEmoji: '☁️', funDescription: 'Soft like floating jungle clouds!'),
    ColorLearningItem(name: 'Brown', color: AppColors.woodBrown, darkShade: AppColors.woodBrownDark, exampleObject: 'Tree Trunk', exampleEmoji: '🪵', funDescription: 'Strong like sturdy oak branches!'),
  ];

  // 8 Shapes
  static const List<ShapeLearningItem> shapesList = [
    ShapeLearningItem(name: 'Circle', kind: ShapeKind.circle, color: AppColors.coralRed, sides: 0, realWorldObject: 'Sun', realWorldEmoji: '🌞', description: 'Round and smooth with no corners!'),
    ShapeLearningItem(name: 'Square', kind: ShapeKind.square, color: AppColors.skyBlue, sides: 4, realWorldObject: 'Gift Box', realWorldEmoji: '🎁', description: 'Four equal sides and four neat corners!'),
    ShapeLearningItem(name: 'Triangle', kind: ShapeKind.triangle, color: AppColors.jungleGreen, sides: 3, realWorldObject: 'Mountain Peak', realWorldEmoji: '⛰️', description: 'Three strong sides meeting at three points!'),
    ShapeLearningItem(name: 'Rectangle', kind: ShapeKind.rectangle, color: AppColors.coralOrange, sides: 4, realWorldObject: 'Story Book', realWorldEmoji: '📖', description: 'Two long sides and two short sides!'),
    ShapeLearningItem(name: 'Star', kind: ShapeKind.star, color: AppColors.sunshineYellow, sides: 10, realWorldObject: 'Twinkle Star', realWorldEmoji: '⭐', description: 'Sparkling points shining bright!'),
    ShapeLearningItem(name: 'Heart', kind: ShapeKind.heart, color: AppColors.berryPink, sides: 0, realWorldObject: 'Love Badge', realWorldEmoji: '💖', description: 'A warm shape full of kindness!'),
    ShapeLearningItem(name: 'Oval', kind: ShapeKind.oval, color: AppColors.orchidPurple, sides: 0, realWorldObject: 'Bird Egg', realWorldEmoji: '🥚', description: 'Like a gently stretched circle!'),
    ShapeLearningItem(name: 'Diamond', kind: ShapeKind.diamond, color: AppColors.aquaTeal, sides: 4, realWorldObject: 'Kite', realWorldEmoji: '🪁', description: 'A sparkling tilted gem shape!'),
  ];

  // Animals across all 5 categories
  static const List<AnimalItem> animalsList = [
    AnimalItem(id: 'lion', name: 'Lion', group: AnimalGroup.wild, emoji: '🦁', soundText: 'ROAAAR!', habitat: 'Golden Savanna', funFact: 'Lions live together in cozy family groups called prides!', accentColor: AppColors.mangoOrange),
    AnimalItem(id: 'elephant', name: 'Elephant', group: AnimalGroup.wild, emoji: '🐘', soundText: 'PAWOOO!', habitat: 'Misty Jungle', funFact: 'Elephants have the biggest ears and love splashing in mud!', accentColor: AppColors.pastelCyan),
    AnimalItem(id: 'monkey', name: 'Monkey', group: AnimalGroup.wild, emoji: '🐵', soundText: 'OOH-OOH AAH-AAH!', habitat: 'Rainforest Canopy', funFact: 'Monkeys peel bananas from the bottom just like pros!', accentColor: AppColors.terracotta),
    AnimalItem(id: 'giraffe', name: 'Giraffe', group: AnimalGroup.wild, emoji: '🦒', soundText: 'HUMMM!', habitat: 'Tall Tree Plains', funFact: 'A giraffe’s neck can reach the very highest treetop leaves!', accentColor: AppColors.sunshineYellow),
    AnimalItem(id: 'tiger', name: 'Tiger', group: AnimalGroup.wild, emoji: '🐯', soundText: 'GRRR-ROAR!', habitat: 'Bamboo Forest', funFact: 'Unlike many cats, tigers actually love swimming in cool rivers!', accentColor: AppColors.coralOrange),
    AnimalItem(id: 'dog', name: 'Puppy', group: AnimalGroup.domestic, emoji: '🐶', soundText: 'WOOF WOOF!', habitat: 'Cozy Home', funFact: 'Puppies wag their tails to show how happy they are to see you!', accentColor: AppColors.pumpkinOrange),
    AnimalItem(id: 'cat', name: 'Kitten', group: AnimalGroup.domestic, emoji: '🐱', soundText: 'MEOW PURR!', habitat: 'Sunny Porch', funFact: 'Kittens purr softly when they feel safe and loved!', accentColor: AppColors.berryPink),
    AnimalItem(id: 'cow', name: 'Cow', group: AnimalGroup.domestic, emoji: '🐮', soundText: 'MOOOO!', habitat: 'Green Meadow', funFact: 'Cows have best friends in their herd and love staying together!', accentColor: AppColors.jungleGreen),
    AnimalItem(id: 'sheep', name: 'Sheep', group: AnimalGroup.domestic, emoji: '🐑', soundText: 'BAAAA!', habitat: 'Rolling Hills', funFact: 'Sheep have super wooly coats and recognize friendly faces!', accentColor: AppColors.skyBlue),
    AnimalItem(id: 'parrot', name: 'Parrot', group: AnimalGroup.birds, emoji: '🦜', soundText: 'SQUAWK HELLO!', habitat: 'Tropical Trees', funFact: 'Parrots have bright rainbow feathers and love dancing to beats!', accentColor: AppColors.jungleGreen),
    AnimalItem(id: 'owl', name: 'Owl', group: AnimalGroup.birds, emoji: '🦉', soundText: 'HOOT HOOT!', habitat: 'Moonlit Woods', funFact: 'Owls fly silently through the night sky looking for snacks!', accentColor: AppColors.orchidPurple),
    AnimalItem(id: 'duck', name: 'Duck', group: AnimalGroup.birds, emoji: '🦆', soundText: 'QUACK QUACK!', habitat: 'Lily Pond', funFact: 'Duck feathers are waterproof so water rolls right off!', accentColor: AppColors.amberGold),
    AnimalItem(id: 'penguin', name: 'Penguin', group: AnimalGroup.birds, emoji: '🐧', soundText: 'CHIRP HONK!', habitat: 'Icy Coast', funFact: 'Penguins cannot fly in the air, but they fly super fast underwater!', accentColor: AppColors.skyBlue),
    AnimalItem(id: 'dolphin', name: 'Dolphin', group: AnimalGroup.sea, emoji: '🐬', soundText: 'CLICK WHISTLE!', habitat: 'Coral Lagoon', funFact: 'Dolphins give each other special whistling names!', accentColor: AppColors.skyBlue),
    AnimalItem(id: 'octopus', name: 'Octopus', group: AnimalGroup.sea, emoji: '🐙', soundText: 'SPLASH BLOOP!', habitat: 'Reef Cave', funFact: 'An octopus has eight clever arms and three beating hearts!', accentColor: AppColors.berryPink),
    AnimalItem(id: 'whale', name: 'Whale', group: AnimalGroup.sea, emoji: '🐳', soundText: 'WHOOOOSH!', habitat: 'Deep Blue Sea', funFact: 'Humpback whales sing beautiful underwater songs!', accentColor: AppColors.royalBlue),
    AnimalItem(id: 'turtle', name: 'Sea Turtle', group: AnimalGroup.sea, emoji: '🐢', soundText: 'SWISH SPLASH!', habitat: 'Seagrass Bay', funFact: 'Sea turtles can travel thousands of miles across the ocean!', accentColor: AppColors.aquaTeal),
    AnimalItem(id: 'butterfly', name: 'Butterfly', group: AnimalGroup.insects, emoji: '🦋', soundText: 'FLUTTER FLAP!', habitat: 'Flower Garden', funFact: 'Butterflies actually taste sweet flowers with their tiny feet!', accentColor: AppColors.orchidPurple),
    AnimalItem(id: 'bee', name: 'Honeybee', group: AnimalGroup.insects, emoji: '🐝', soundText: 'BZZZZZ!', habitat: 'Clover Field', funFact: 'Bees do a cute wiggle dance to tell friends where flowers are!', accentColor: AppColors.sunshineYellow),
    AnimalItem(id: 'ladybug', name: 'Ladybug', group: AnimalGroup.insects, emoji: '🐞', soundText: 'TIPPY TAP!', habitat: 'Leafy Bush', funFact: 'Ladybugs help gardens stay healthy by protecting plants!', accentColor: AppColors.crimsonRed),
  ];

  // 8 Adventure Zones
  static const List<AdventureZone> adventureZones = [
    AdventureZone(
      id: 'alphabet_forest',
      name: 'Alphabet Forest',
      subtitle: 'Swing through A–Z canopy trees',
      mascotId: 'monkey',
      mascotName: 'Bongo Monkey',
      route: '/alphabet',
      primaryColor: AppColors.jungleGreen,
      secondaryColor: AppColors.deepForest,
      sceneryEmoji: '🌴',
      requiredStarsToUnlock: 0,
      totalLevels: 3,
      rewardText: 'Golden Banana Badge',
    ),
    AdventureZone(
      id: 'number_mountain',
      name: 'Number Mountain',
      subtitle: 'Climb 1–100 counting peaks',
      mascotId: 'lion',
      mascotName: 'Leo the Lion',
      route: '/numbers',
      primaryColor: AppColors.coralOrange,
      secondaryColor: AppColors.coralOrangeDark,
      sceneryEmoji: '⛰️',
      requiredStarsToUnlock: 0,
      totalLevels: 3,
      rewardText: 'Summit Star Crown',
    ),
    AdventureZone(
      id: 'color_waterfall',
      name: 'Color Waterfall',
      subtitle: 'Splash in rainbow lagoons',
      mascotId: 'parrot',
      mascotName: 'Pip the Parrot',
      route: '/colors-shapes?tab=0',
      primaryColor: AppColors.berryPink,
      secondaryColor: AppColors.berryPinkDark,
      sceneryEmoji: '🌈',
      requiredStarsToUnlock: 0,
      totalLevels: 3,
      rewardText: 'Rainbow Feather',
    ),
    AdventureZone(
      id: 'animal_kingdom',
      name: 'Animal Kingdom',
      subtitle: 'Meet wild & friendly creatures',
      mascotId: 'elephant',
      mascotName: 'Tilly Elephant',
      route: '/animals',
      primaryColor: AppColors.sunshineYellow,
      secondaryColor: AppColors.sunshineYellowDark,
      sceneryEmoji: '🦁',
      requiredStarsToUnlock: 0,
      totalLevels: 3,
      rewardText: 'Safari Explorer Hat',
    ),
    AdventureZone(
      id: 'shape_valley',
      name: 'Shape Valley',
      subtitle: 'Sort gems & build shapes',
      mascotId: 'giraffe',
      mascotName: 'Zuzu Giraffe',
      route: '/colors-shapes?tab=1',
      primaryColor: AppColors.skyBlue,
      secondaryColor: AppColors.skyBlueDark,
      sceneryEmoji: '🔷',
      requiredStarsToUnlock: 20,
      totalLevels: 3,
      rewardText: 'Crystal Gem Trophy',
    ),
    AdventureZone(
      id: 'ocean_discovery',
      name: 'Ocean Discovery',
      subtitle: 'Dive with dolphins & turtles',
      mascotId: 'frog',
      mascotName: 'Coco Frog',
      route: '/animals?group=sea',
      primaryColor: AppColors.aquaTeal,
      secondaryColor: AppColors.aquaTealDeep,
      sceneryEmoji: '🐚',
      requiredStarsToUnlock: 35,
      totalLevels: 3,
      rewardText: 'Pearl Shell Compass',
    ),
    AdventureZone(
      id: 'space_adventure',
      name: 'Space Adventure',
      subtitle: 'Blast off to planets & stars',
      mascotId: 'parrot',
      mascotName: 'Astro Pip',
      route: '/explore/basic_science',
      primaryColor: AppColors.orchidPurple,
      secondaryColor: AppColors.orchidPurpleDark,
      sceneryEmoji: '🚀',
      requiredStarsToUnlock: 50,
      totalLevels: 3,
      rewardText: 'Galaxy Rocket Medal',
    ),
    AdventureZone(
      id: 'puzzle_village',
      name: 'Puzzle Village',
      subtitle: 'Solve brainy jungle quests',
      mascotId: 'monkey',
      mascotName: 'Clever Bongo',
      route: '/mini-games',
      primaryColor: AppColors.indigoBright,
      secondaryColor: AppColors.indigoDark,
      sceneryEmoji: '🧩',
      requiredStarsToUnlock: 65,
      totalLevels: 3,
      rewardText: 'Grand Master Key',
    ),
  ];

  // Rewards & Badges
  static const List<RewardBadge> rewardBadges = [
    RewardBadge(id: 'first_step', title: 'Jungle Starter', description: 'Earned your very first star!', emoji: '🌱', color: AppColors.jungleGreen, requiredStars: 1),
    RewardBadge(id: 'star_collector', title: 'Star Catcher', description: 'Collected 25 glowing stars!', emoji: '⭐', color: AppColors.sunshineYellow, requiredStars: 25),
    RewardBadge(id: 'quiz_whiz', title: 'Clever Cub', description: 'Earned 50 stars across games!', emoji: '🧠', color: AppColors.skyBlue, requiredStars: 50),
    RewardBadge(id: 'safari_hero', title: 'Safari Hero', description: 'Reached 80 adventure stars!', emoji: '🦁', color: AppColors.coralOrange, requiredStars: 80),
    RewardBadge(id: 'rainbow_artist', title: 'Rainbow Maker', description: 'Unlocked 120 stars!', emoji: '🌈', color: AppColors.berryPink, requiredStars: 120),
    RewardBadge(id: 'jungle_king', title: 'Grand Explorer', description: 'Mastered 160+ stars!', emoji: '👑', color: AppColors.orchidPurple, requiredStars: 160),
  ];

  static const List<UnlockableCompanion> companions = [
    UnlockableCompanion(id: 'lion', name: 'Leo the Lion', role: 'Brave Guide', funQuote: 'Roar! Ready for an awesome quest today?', unlockStars: 0, color: AppColors.coralOrange),
    UnlockableCompanion(id: 'parrot', name: 'Pip the Parrot', role: 'Voice Buddy', funQuote: 'Squawk! Let’s sing & learn new words!', unlockStars: 5, color: AppColors.jungleGreen),
    UnlockableCompanion(id: 'monkey', name: 'Bongo Monkey', role: 'Tree Climber', funQuote: 'Ooh-ooh! Let’s swing into the ABCs!', unlockStars: 20, color: AppColors.woodBrown),
    UnlockableCompanion(id: 'frog', name: 'Coco the Frog', role: 'River Hopper', funQuote: 'Ribbit! Splash into counting fun!', unlockStars: 40, color: AppColors.aquaTeal),
    UnlockableCompanion(id: 'elephant', name: 'Tilly Elephant', role: 'Gentle Giant', funQuote: 'Pawooo! Memory games are my favorite!', unlockStars: 60, color: AppColors.skyBlue),
    UnlockableCompanion(id: 'giraffe', name: 'Zuzu Giraffe', role: 'Sky Spotter', funQuote: 'Look how high your stars are climbing!', unlockStars: 90, color: AppColors.sunshineYellow),
  ];

  // Topic Modules for Category Explorer
  static final Map<String, ExplorerTopicData> explorerTopics = {
    'fruits_vegetables': const ExplorerTopicData(
      id: 'fruits_vegetables',
      title: 'Fruits & Vegetables',
      subtitle: 'Tap to hear & taste healthy rainbow foods!',
      mascotId: 'monkey',
      themeColor: AppColors.strawberryRed,
      cards: [
        ExplorerLessonCard(title: 'Apple', subtitle: 'Crunchy Red Fruit', emoji: '🍎', spokenText: 'Apple! A crunchy red fruit.', funFact: 'Apples give you energy to run and play!', color: AppColors.coralRed),
        ExplorerLessonCard(title: 'Banana', subtitle: 'Sweet Yellow Fruit', emoji: '🍌', spokenText: 'Banana! A sweet yellow fruit.', funFact: 'Monkeys love bananas because they are full of potassium!', color: AppColors.sunshineYellow),
        ExplorerLessonCard(title: 'Carrot', subtitle: 'Orange Vegetable', emoji: '🥕', spokenText: 'Carrot! A crunchy orange vegetable.', funFact: 'Carrots help keep your eyes super sharp!', color: AppColors.coralOrange),
        ExplorerLessonCard(title: 'Broccoli', subtitle: 'Tiny Green Trees', emoji: '🥦', spokenText: 'Broccoli! Looks like tiny green trees.', funFact: 'Broccoli makes your muscles and bones strong!', color: AppColors.jungleGreen),
        ExplorerLessonCard(title: 'Strawberry', subtitle: 'Berry Sweet', emoji: '🍓', spokenText: 'Strawberry! Sweet red berry.', funFact: 'Strawberries are the only fruit with seeds on the outside!', color: AppColors.berryPink),
        ExplorerLessonCard(title: 'Watermelon', subtitle: 'Juicy Summer Slice', emoji: '🍉', spokenText: 'Watermelon! Cool and juicy.', funFact: 'Watermelon is mostly water to keep you refreshed!', color: AppColors.aquaTeal),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'Which one is a crunchy ORANGE vegetable?', emojiHint: '🥗', options: ['Carrot 🥕', 'Banana 🍌', 'Grapes 🍇'], correctIndex: 0),
        ExplorerQuizQuestion(prompt: 'Which vegetable looks like tiny green trees?', emojiHint: '🌳', options: ['Apple 🍎', 'Broccoli 🥦', 'Corn 🌽'], correctIndex: 1),
        ExplorerQuizQuestion(prompt: 'Which fruit has seeds on the outside?', emojiHint: '🌱', options: ['Strawberry 🍓', 'Banana 🍌', 'Pear 🍐'], correctIndex: 0),
      ],
    ),
    'body_parts': const ExplorerTopicData(
      id: 'body_parts',
      title: 'Body Parts',
      subtitle: 'Discover how amazing our body is!',
      mascotId: 'elephant',
      themeColor: AppColors.orchidPurple,
      cards: [
        ExplorerLessonCard(title: 'Eyes', subtitle: 'For Seeing Colors', emoji: '👀', spokenText: 'Eyes! We use our eyes to see the colorful jungle.', funFact: 'You blink thousands of times every single day!', color: AppColors.skyBlue),
        ExplorerLessonCard(title: 'Ears', subtitle: 'For Hearing Music', emoji: '👂', spokenText: 'Ears! We listen to animal sounds with our ears.', funFact: 'Ears also help you keep your balance when hopping!', color: AppColors.coralOrange),
        ExplorerLessonCard(title: 'Nose', subtitle: 'For Smelling Flowers', emoji: '👃', spokenText: 'Nose! We smell yummy fruit and flowers with our nose.', funFact: 'Your nose can recognize thousands of yummy scents!', color: AppColors.berryPink),
        ExplorerLessonCard(title: 'Hands', subtitle: 'For Clapping & Drawing', emoji: '🙌', spokenText: 'Hands! We clap, wave, and draw with our hands.', funFact: 'Each hand has 5 clever fingers ready to explore!', color: AppColors.jungleGreen),
        ExplorerLessonCard(title: 'Feet', subtitle: 'For Jumping & Dancing', emoji: '🦶', spokenText: 'Feet! We run, jump, and dance with our feet.', funFact: 'There are 26 tiny bones inside each foot!', color: AppColors.orchidPurple),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'What do we use to smell sweet flowers?', emojiHint: '🌸', options: ['Nose 👃', 'Hands 🙌', 'Feet 🦶'], correctIndex: 0),
        ExplorerQuizQuestion(prompt: 'Which body part helps you listen to birds singing?', emojiHint: '🐦', options: ['Eyes 👀', 'Ears 👂', 'Nose 👃'], correctIndex: 1),
        ExplorerQuizQuestion(prompt: 'What do we use to clap and paint pictures?', emojiHint: '🎨', options: ['Hands 🙌', 'Ears 👂', 'Eyes 👀'], correctIndex: 0),
      ],
    ),
    'vehicles': const ExplorerTopicData(
      id: 'vehicles',
      title: 'Vehicles',
      subtitle: 'Zoom across land, sea, and sky!',
      mascotId: 'lion',
      themeColor: AppColors.cyanMid,
      cards: [
        ExplorerLessonCard(title: 'Train', subtitle: 'Choo-Choo on Tracks', emoji: '🚂', spokenText: 'Train! Choo choo along the railway.', funFact: 'Trains can pull dozens of heavy cars at once!', color: AppColors.coralRed),
        ExplorerLessonCard(title: 'Airplane', subtitle: 'Flying High in Clouds', emoji: '✈️', spokenText: 'Airplane! Flying high above the clouds.', funFact: 'Airplanes have wings shaped like birds to lift up!', color: AppColors.skyBlue),
        ExplorerLessonCard(title: 'Fire Truck', subtitle: 'Wee-Woo Rescue Hero', emoji: '🚒', spokenText: 'Fire Truck! Helping keep everyone safe.', funFact: 'Fire trucks carry super long ladders and hoses!', color: AppColors.crimsonRed),
        ExplorerLessonCard(title: 'Sailboat', subtitle: 'Gliding on Waves', emoji: '⛵', spokenText: 'Sailboat! Catching the ocean breeze.', funFact: 'Sailboats use wind power instead of fuel!', color: AppColors.aquaTeal),
        ExplorerLessonCard(title: 'Rocket', subtitle: 'Blast Off to Space', emoji: '🚀', spokenText: 'Rocket! 3, 2, 1, Blast off!', funFact: 'Rockets zoom faster than a speeding jet into space!', color: AppColors.orchidPurple),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'Which vehicle flies astronauts to the Moon?', emojiHint: '🌕', options: ['Sailboat ⛵', 'Rocket 🚀', 'Bicycle 🚲'], correctIndex: 1),
        ExplorerQuizQuestion(prompt: 'Which vehicle rides on steel tracks?', emojiHint: '🛤️', options: ['Train 🚂', 'Airplane ✈️', 'Ship 🚢'], correctIndex: 0),
      ],
    ),
    'basic_words': const ExplorerTopicData(
      id: 'basic_words',
      title: 'Basic Words',
      subtitle: 'Build your reading superpower!',
      mascotId: 'parrot',
      themeColor: AppColors.indigoBright,
      cards: [
        ExplorerLessonCard(title: 'SUN', subtitle: 'S - U - N', emoji: '☀️', spokenText: 'Sun! S, U, N, Sun.', funFact: 'A 3-letter word that lights up our sky!', color: AppColors.mangoOrange),
        ExplorerLessonCard(title: 'TREE', subtitle: 'T - R - E - E', emoji: '🌳', spokenText: 'Tree! T, R, E, E, Tree.', funFact: 'Trees give us fresh oxygen and shade!', color: AppColors.jungleGreen),
        ExplorerLessonCard(title: 'BOOK', subtitle: 'B - O - O - K', emoji: '📖', spokenText: 'Book! B, O, O, K, Book.', funFact: 'Reading books takes you on magical adventures!', color: AppColors.skyBlue),
        ExplorerLessonCard(title: 'STAR', subtitle: 'S - T - A - R', emoji: '⭐', spokenText: 'Star! S, T, A, R, Star.', funFact: 'You earn shiny stars every time you learn!', color: AppColors.sunshineYellow),
        ExplorerLessonCard(title: 'FROG', subtitle: 'F - R - O - G', emoji: '🐸', spokenText: 'Frog! F, R, O, G, Frog.', funFact: 'Coco the Frog loves hopping over lily pads!', color: AppColors.aquaTeal),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'Which word matches ☀️?', emojiHint: '☀️', options: ['SUN', 'FROG', 'BOOK'], correctIndex: 0),
        ExplorerQuizQuestion(prompt: 'Which word matches 📖?', emojiHint: '📖', options: ['STAR', 'BOOK', 'TREE'], correctIndex: 1),
      ],
    ),
    'phonics': const ExplorerTopicData(
      id: 'phonics',
      title: 'Phonics Lab',
      subtitle: 'Tap to hear letter sounds & blends!',
      mascotId: 'parrot',
      themeColor: AppColors.emeraldMint,
      cards: [
        ExplorerLessonCard(title: 'SH - Ship', subtitle: 'Shhh like quiet waves', emoji: '🚢', spokenText: 'Sh! Sh as in Ship and Shell.', funFact: 'S and H together make the gentle shhh sound!', color: AppColors.skyBlue),
        ExplorerLessonCard(title: 'CH - Cheese', subtitle: 'Ch-ch like a train!', emoji: '🧀', spokenText: 'Ch! Ch as in Cheese and Cherry.', funFact: 'C and H team up to make the choo-choo sound!', color: AppColors.sunshineYellow),
        ExplorerLessonCard(title: 'TH - Thumb', subtitle: 'Thhh soft breeze', emoji: '👍', spokenText: 'Th! Th as in Thumb and Three.', funFact: 'Put your tongue gently between teeth to say TH!', color: AppColors.coralOrange),
        ExplorerLessonCard(title: 'BL - Blue', subtitle: 'B + L blend', emoji: '🫐', spokenText: 'Bl! Bl as in Blue and Blossom.', funFact: 'Blend B and L smoothly together!', color: AppColors.indigoBright),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'Which word starts with SH?', emojiHint: '🐚', options: ['Shell 🐚', 'Cat 🐱', 'Ball ⚽'], correctIndex: 0),
        ExplorerQuizQuestion(prompt: 'Which sound starts the word Cheese 🧀?', emojiHint: '🧀', options: ['BL', 'CH', 'TH'], correctIndex: 1),
      ],
    ),
    'rhymes': const ExplorerTopicData(
      id: 'rhymes',
      title: 'Rhymes & Poems',
      subtitle: 'Tap any rhyme card to hear Pip read & sing!',
      mascotId: 'parrot',
      themeColor: AppColors.magentaPink,
      cards: [
        ExplorerLessonCard(
          title: 'Twinkle Little Star',
          subtitle: 'Tap to listen!',
          emoji: '🌟',
          spokenText: 'Twinkle, twinkle, little star, how I wonder what you are! Up above the world so high, like a diamond in the sky!',
          funFact: 'Stars look tiny only because they are very far away!',
          color: AppColors.indigoBright,
        ),
        ExplorerLessonCard(
          title: 'Happy Jungle Beat',
          subtitle: 'Jungle Juniors Original',
          emoji: '🥁',
          spokenText: 'Stomp like an elephant, boom boom boom! Swing like a monkey through the jungle room! Roar like Leo, loud and proud, dance with the butterflies under a cloud!',
          funFact: 'Try acting out each animal move while listening!',
          color: AppColors.jungleGreen,
        ),
        ExplorerLessonCard(
          title: 'Five Little Frogs',
          subtitle: 'Counting Rhyme',
          emoji: '🐸',
          spokenText: 'Five little speckled frogs, sitting on a speckled log, eating the most delicious bugs, yum yum! One jumped into the pool, where it was nice and cool, now there are four green speckled frogs!',
          funFact: 'Singing counting rhymes makes math super fun!',
          color: AppColors.aquaTeal,
        ),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'What is "like a diamond in the sky"?', emojiHint: '✨', options: ['Little Star 🌟', 'Frog 🐸', 'Banana 🍌'], correctIndex: 0),
        ExplorerQuizQuestion(prompt: 'Who sits on a speckled log in the rhyme?', emojiHint: '🪵', options: ['Lions 🦁', 'Speckled Frogs 🐸', 'Penguins 🐧'], correctIndex: 1),
      ],
    ),
    'general_knowledge': const ExplorerTopicData(
      id: 'general_knowledge',
      title: 'General Knowledge',
      subtitle: 'Amazing facts about our wonderful world!',
      mascotId: 'giraffe',
      themeColor: AppColors.emeraldMint,
      cards: [
        ExplorerLessonCard(title: 'Seven Continents', subtitle: 'Our Big Planet Earth', emoji: '🌍', spokenText: 'Planet Earth has seven big lands called continents!', funFact: 'Africa, Asia, Europe, North America, South America, Australia, and Antarctica!', color: AppColors.skyBlue),
        ExplorerLessonCard(title: 'Four Seasons', subtitle: 'Spring, Summer, Autumn, Winter', emoji: '🍂', spokenText: 'The year has four seasons: Spring, Summer, Autumn, and Winter.', funFact: 'In Spring flowers bloom, and in Winter snowflakes fall!', color: AppColors.coralOrange),
        ExplorerLessonCard(title: '7 Rainbow Colors', subtitle: 'ROYGBIV Magic', emoji: '🌈', spokenText: 'A rainbow has seven colors: Red, Orange, Yellow, Green, Blue, Indigo, and Violet!', funFact: 'You can only see a rainbow when the sun is behind you!', color: AppColors.berryPink),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'How many colors are in a rainbow?', emojiHint: '🌈', options: ['3 colors', '7 colors', '12 colors'], correctIndex: 1),
        ExplorerQuizQuestion(prompt: 'Which season brings blooming flowers?', emojiHint: '🌸', options: ['Spring', 'Winter', 'Night'], correctIndex: 0),
      ],
    ),
    'basic_science': const ExplorerTopicData(
      id: 'basic_science',
      title: 'Basic Science',
      subtitle: 'Explore plants, planets & weather!',
      mascotId: 'giraffe',
      themeColor: AppColors.royalBlue,
      cards: [
        ExplorerLessonCard(title: 'How Plants Grow', subtitle: 'Sun + Water + Soil', emoji: '🌱', spokenText: 'Plants need sunlight, water, and soil to grow tall and green!', funFact: 'Leaves act like tiny solar panels catching sunshine!', color: AppColors.jungleGreen),
        ExplorerLessonCard(title: 'Water Cycle', subtitle: 'Rain to Clouds & Back', emoji: '🌧️', spokenText: 'Sun warms water into mist, makes fluffy clouds, and falls as rain!', funFact: 'The water you drink today has been on Earth for millions of years!', color: AppColors.skyBlue),
        ExplorerLessonCard(title: 'Our Solar System', subtitle: '8 Amazing Planets', emoji: '🪐', spokenText: 'Earth and seven other planets orbit around our warm Sun!', funFact: 'Saturn has giant sparkling rings made of ice and rock!', color: AppColors.orchidPurple),
        ExplorerLessonCard(title: 'Magnets', subtitle: 'Invisible Pull Power', emoji: '🧲', spokenText: 'Magnets pull special metals like iron without even touching!', funFact: 'Earth itself acts like a giant friendly magnet!', color: AppColors.crimsonRed),
      ],
      quiz: [
        ExplorerQuizQuestion(prompt: 'What do plants need to grow big and strong?', emojiHint: '🌱', options: ['Sunlight & Water ☀️💧', 'Candy 🍬', 'Snowballs ❄️'], correctIndex: 0),
        ExplorerQuizQuestion(prompt: 'Which planet is famous for its big icy rings?', emojiHint: '🌌', options: ['Saturn 🪐', 'Mars 🔴', 'Moon 🌕'], correctIndex: 0),
      ],
    ),
  };

  // ===========================================================================
  // Bilingual Hindi Learning Curriculum & Helpers
  // ===========================================================================
  static const Map<String, (String hindiWord, String translit)> alphabetHindiHints = {
    'A': ('सेब', 'Seb'),
    'B': ('गेंद', 'Gend'),
    'C': ('बिल्ली', 'Billi'),
    'D': ('कुत्ता', 'Kutta'),
    'E': ('हाथी', 'Haathi'),
    'F': ('मेंढक', 'Mendhak'),
    'G': ('जिराफ़', 'Jiraf'),
    'H': ('टोपी', 'Topi'),
    'I': ('बर्फ़ का घर', 'Barf ka Ghar'),
    'J': ('जेलीफ़िश', 'Jellyfish'),
    'K': ('पतंग', 'Patang'),
    'L': ('शेर', 'Sher'),
    'M': ('बंदर', 'Bandar'),
    'N': ('घोंसला', 'Ghonsla'),
    'O': ('उल्लू', 'Ullu'),
    'P': ('तोता', 'Tota'),
    'Q': ('रानी', 'Rani'),
    'R': ('इंद्रधनुष', 'Indradhanush'),
    'S': ('सूरज', 'Sooraj'),
    'T': ('कछुआ', 'Kachhua'),
    'U': ('छाता', 'Chhata'),
    'V': ('ज्वालामुखी', 'Jwalamukhi'),
    'W': ('व्हेल', 'Whale'),
    'X': ('जायलोफोन', 'Xylophone'),
    'Y': ('याक', 'Yak'),
    'Z': ('ज़ेब्रा', 'Zebra'),
  };

  static (String hindiDigits, String hindiWord, String translit) numberToHindi(int n) {
    const devDigits = ['०', '१', '२', '३', '४', '५', '६', '७', '८', '९'];
    final digits = n
        .toString()
        .split('')
        .map((c) => devDigits[int.parse(c)])
        .join();

    const words1to20 = [
      ('शून्य', 'Shoonya'),
      ('एक', 'Ek'),
      ('दो', 'Do'),
      ('तीन', 'Teen'),
      ('चार', 'Chaar'),
      ('पाँच', 'Paanch'),
      ('छह', 'Chhah'),
      ('सात', 'Saat'),
      ('आठ', 'Aath'),
      ('नौ', 'Nau'),
      ('दस', 'Das'),
      ('ग्यारह', 'Gyaarah'),
      ('बारह', 'Baarah'),
      ('तेरह', 'Terah'),
      ('चौदह', 'Chaudah'),
      ('पंद्रह', 'Pandrah'),
      ('सोलह', 'Solah'),
      ('सत्रह', 'Satrah'),
      ('अठारह', 'Athaarah'),
      ('उन्नीस', 'Unnees'),
      ('बीस', 'Bees'),
    ];
    if (n <= 20) {
      return (digits, words1to20[n].$1, words1to20[n].$2);
    }
    if (n == 100) return (digits, 'सौ', 'Sau');
    const tensWords = [
      ('', ''),
      ('', ''),
      ('बीस', 'Bees'),
      ('तीस', 'Tees'),
      ('चालीस', 'Chaalees'),
      ('पचास', 'Pachaas'),
      ('साठ', 'Saath'),
      ('सत्तर', 'Sattar'),
      ('अस्सी', 'Assi'),
      ('नब्बे', 'Nabbe'),
    ];
    final t = n ~/ 10;
    final o = n % 10;
    if (o == 0) return (digits, tensWords[t].$1, tensWords[t].$2);
    return (digits, '${tensWords[t].$1} ${words1to20[o].$1}', '${tensWords[t].$2}-${words1to20[o].$2}');
  }

  /// Step-by-step tracing suggestions for uppercase letters A–Z (EN / HI).
  static String letterTraceGuide(String letter, {bool isHindi = false}) {
    final key = letter.toUpperCase();
    const en = {
      'A': 'Start at the top: slant down left, slant down right, then cross the middle!',
      'B': 'Draw a straight line down, then add two round bumps on the right!',
      'C': 'Start near the top right and curve smoothly around to the left like a moon!',
      'D': 'Draw straight down first, then draw one big round curve to the right!',
      'E': 'Straight line down, then top bar, middle bar, and bottom bar!',
      'F': 'Straight line down, then top bar and a shorter middle bar!',
      'G': 'Curve like a C, then step up slightly and pull a short bar in!',
      'H': 'Two tall straight lines down, then connect them across the middle!',
      'I': 'Draw one straight line down, with a tiny hat on top and shoes below!',
      'J': 'Go straight down and scoop gently to the left like an umbrella handle!',
      'K': 'Tall line down, then kick in from the top right and out to the bottom right!',
      'L': 'Draw straight down, then slide flat to the right at the bottom!',
      'M': 'Line up, slant down to the middle, slant back up, and straight down!',
      'N': 'Line straight up, slide diagonally down right, then straight back up!',
      'O': 'Start at the top and draw one smooth round circle all the way back!',
      'P': 'Straight line down, then one round bump at the top right!',
      'Q': 'Draw a big round O, then add a cute little tail at the bottom right!',
      'R': 'Make a P first, then kick one slanted leg down to the bottom right!',
      'S': 'Start at the top right and wiggle left, then right, then left like a snake!',
      'T': 'Straight line down the center, then draw a flat roof across the top!',
      'U': 'Go down, scoop gently along the bottom, and curve straight back up!',
      'V': 'Slant down right to a point, then slant right back up to the top!',
      'W': 'Go down, up, down, and up to make two zig-zag valleys!',
      'X': 'Slant down right, lift your finger, and cross it by slanting down left!',
      'Y': 'Draw a small V on top, then a straight tail down from the middle!',
      'Z': 'Slide across the top, zip diagonally down left, then slide right!',
    };
    const hi = {
      'A': 'ऊपर से शुरू करें: बाएँ नीचे, दाएँ नीचे और बीच में आड़ी रेखा खींचें!',
      'B': 'सीधी लाइन नीचे खींचें, फिर दाईं ओर दो गोल गोले बनाएं!',
      'C': 'ऊपर दाएँ से शुरू कर चाँद की तरह बाएँ घुमाएँ!',
      'D': 'पहले सीधी लाइन नीचे खींचें, फिर दाईं तरफ एक बड़ा गोला जोड़ें!',
      'E': 'सीधी लाइन नीचे, फिर ऊपर, बीच और नीचे की छोटी रेखाएँ!',
      'F': 'सीधी लाइन नीचे, फिर ऊपर और बीच में एक छोटी रेखा!',
      'G': 'C की तरह मोड़ें, फिर थोड़ा ऊपर आकर अंदर एक छोटी रेखा खींचें!',
      'H': 'दो सीधी खड़ी रेखाएँ खींचें और बीच में मिलाएँ!',
      'I': 'एक सीधी खड़ी रेखा, ऊपर और नीचे छोटी-छोटी रेखाएँ!',
      'J': 'सीधे नीचे आएँ और छाते के हैंडल की तरह बाएँ मोड़ें!',
      'K': 'सीधी लाइन नीचे, फिर बीच से ऊपर और नीचे तिरछी रेखाएँ!',
      'L': 'सीधे नीचे आएँ और फिर नीचे दाईं ओर आड़ी रेखा खींचें!',
      'M': 'ऊपर जाएँ, बीच तक तिरछे नीचे, फिर ऊपर और सीधे नीचे!',
      'N': 'ऊपर सीधी लाइन, तिरछे नीचे दाएँ और फिर सीधे ऊपर!',
      'O': 'ऊपर से शुरू करके एक पूरा गोल वृत्त बनाएं!',
      'P': 'सीधी लाइन नीचे, फिर ऊपर दाएँ एक गोल घुमाव बनाएं!',
      'Q': 'पहले गोल O बनाएं, फिर नीचे दाएँ एक छोटी पूँछ जोड़ें!',
      'R': 'पहले P बनाएं, फिर नीचे दाएँ एक तिरछा पैर खींचें!',
      'S': 'ऊपर दाएँ से साँप की तरह बाएँ-दाएँ-बाएँ लहर बनाएं!',
      'T': 'ऊपर एक सीधी छत बनाएं और बीच से नीचे लाइन खींचें!',
      'U': 'नीचे आएँ, गोलाई से मुड़ें और सीधे ऊपर ले जाएँ!',
      'V': 'तिरछे नीचे बिंदु तक आएँ और फिर तिरछे ऊपर जाएँ!',
      'W': 'नीचे, ऊपर, नीचे और ऊपर — दो ज़िग-ज़ैग घाटियाँ बनाएं!',
      'X': 'एक तिरछी लाइन दाएँ नीचे, फिर उसे काटती दूसरी बाएँ नीचे!',
      'Y': 'ऊपर छोटा V बनाएं और बीच से नीचे सीधी पूँछ खींचें!',
      'Z': 'ऊपर आड़ी रेखा, तिरछे नीचे बाएँ, फिर नीचे आड़ी रेखा!',
    };
    if (isHindi) {
      return hi[key] ?? 'हल्के अक्षर के ऊपर धीरे-धीरे अपनी उंगली चलाएं!';
    }
    return en[key] ?? 'Trace slowly over the faint letter with your finger!';
  }

  /// Step-by-step tracing suggestions for digits 0–9 (EN / HI).
  static String numberTraceGuide(int digit, {bool isHindi = false}) {
    const en = {
      0: 'Start at the top and draw one smooth oval all the way around!',
      1: 'Start near the top and pull one straight line straight down!',
      2: 'Curve over the top, slide diagonally down left, then straight right!',
      3: 'Make a tiny top curve to the middle, then a bottom curve!',
      4: 'Short line down, slide right, lift up, then tall straight line down!',
      5: 'Go across the top, short line down, then a big round belly!',
      6: 'Curve down from the top and tuck into a cozy round loop at the bottom!',
      7: 'Slide flat across the top, then zip diagonally down to the left!',
      8: 'Draw an S curving down, then loop right back up to the top!',
      9: 'Draw a small circle at the top, then drop a straight line down!',
    };
    const hi = {
      0: 'ऊपर से शुरू करके एक पूरा अंडाकार गोला बनाएं!',
      1: 'ऊपर से शुरू करके एक सीधी खड़ी रेखा नीचे खींचें!',
      2: 'ऊपर गोल घुमाएँ, तिरछे नीचे बाएँ आएँ और फिर सीधी आड़ी रेखा!',
      3: 'ऊपर एक छोटा मोड़, फिर नीचे दूसरा गोल मोड़ बनाएं!',
      4: 'नीचे थोड़ी लाइन, दाएँ आड़ी रेखा, फिर लंबी खड़ी लाइन!',
      5: 'ऊपर आड़ी रेखा, नीचे छोटी लाइन और फिर गोल पेट बनाएं!',
      6: 'ऊपर से घूमते हुए नीचे आकर एक गोल लूप बनाएं!',
      7: 'ऊपर आड़ी रेखा और फिर तिरछे नीचे बाएँ खींचें!',
      8: 'S की तरह नीचे जाएँ और फिर घूमकर ऊपर मिलाएँ!',
      9: 'ऊपर एक छोटा गोला बनाएं और दाएँ से नीचे सीधी रेखा!',
    };
    if (isHindi) {
      return hi[digit] ?? 'हल्के अंक के ऊपर धीरे-धीरे अपनी उंगली चलाएं!';
    }
    return en[digit] ?? 'Trace slowly over the faint number with your finger!';
  }

  static const List<HindiItem> hindiItems = [
    // स्वर (Swar - Vowels)
    HindiItem(symbol: 'अ', transliteration: 'a', word: 'अनार', wordTranslit: 'Anaar', englishMeaning: 'Pomegranate', emoji: '🍎', spokenHindi: 'अ से अनार! अनार मीठा और सेहतमंद फल है।', pronunciationGuide: 'Say "uh" like America', group: HindiGroup.swar, cardColor: AppColors.crimsonRed),
    HindiItem(symbol: 'आ', transliteration: 'aa', word: 'आम', wordTranslit: 'Aam', englishMeaning: 'Mango', emoji: '🥭', spokenHindi: 'आ से आम! आम फलों का राजा है।', pronunciationGuide: 'Say "aa" like Father', group: HindiGroup.swar, cardColor: AppColors.mangoOrange),
    HindiItem(symbol: 'इ', transliteration: 'i', word: 'इमली', wordTranslit: 'Imli', englishMeaning: 'Tamarind', emoji: '🫛', spokenHindi: 'इ से इमली! इमली खट्टी-मीठी होती है।', pronunciationGuide: 'Short "i" like Pin', group: HindiGroup.swar, cardColor: AppColors.jungleGreen),
    HindiItem(symbol: 'ई', transliteration: 'ee', word: 'ईख', wordTranslit: 'Eekh', englishMeaning: 'Sugarcane', emoji: '🎋', spokenHindi: 'ई से ईख! ईख से मीठा रस मिलता है।', pronunciationGuide: 'Long "ee" like Tree', group: HindiGroup.swar, cardColor: AppColors.emeraldMint),
    HindiItem(symbol: 'उ', transliteration: 'u', word: 'उल्लू', wordTranslit: 'Ullu', englishMeaning: 'Owl', emoji: '🦉', spokenHindi: 'उ से उल्लू! उल्लू रात को जागता है।', pronunciationGuide: 'Short "oo" like Book', group: HindiGroup.swar, cardColor: AppColors.orchidPurple),
    HindiItem(symbol: 'ऊ', transliteration: 'oo', word: 'ऊन', wordTranslit: 'Oon', englishMeaning: 'Wool', emoji: '🧶', spokenHindi: 'ऊ से ऊन! ऊन से गरम स्वेटर बनता है।', pronunciationGuide: 'Long "oo" like Moon', group: HindiGroup.swar, cardColor: AppColors.berryPink),
    HindiItem(symbol: 'ए', transliteration: 'e', word: 'एड़ी', wordTranslit: 'Edi', englishMeaning: 'Heel', emoji: '🦶', spokenHindi: 'ए से एड़ी! हम एड़ी से चलते और दौड़ते हैं।', pronunciationGuide: 'Say "ay" like Play', group: HindiGroup.swar, cardColor: AppColors.skyBlue),
    HindiItem(symbol: 'ऐ', transliteration: 'ai', word: 'ऐनक', wordTranslit: 'Ainak', englishMeaning: 'Glasses', emoji: '👓', spokenHindi: 'ऐ से ऐनक! ऐनक पहनकर साफ़ दिखता है।', pronunciationGuide: 'Say "ai" like Fair', group: HindiGroup.swar, cardColor: AppColors.indigoBright),
    HindiItem(symbol: 'ओ', transliteration: 'o', word: 'ओखली', wordTranslit: 'Okhli', englishMeaning: 'Mortar', emoji: '🥣', spokenHindi: 'ओ से ओखली! ओखली में मसाले कूटते हैं।', pronunciationGuide: 'Say "o" like Go', group: HindiGroup.swar, cardColor: AppColors.coralOrange),
    HindiItem(symbol: 'औ', transliteration: 'au', word: 'औरत', wordTranslit: 'Aurat', englishMeaning: 'Woman', emoji: '👩', spokenHindi: 'औ से औरत! माँ और दीदी हमारे सबसे अच्छे दोस्त हैं।', pronunciationGuide: 'Say "aw" like Saw', group: HindiGroup.swar, cardColor: AppColors.magentaPink),
    HindiItem(symbol: 'अं', transliteration: 'am', word: 'अंगूर', wordTranslit: 'Angoor', englishMeaning: 'Grapes', emoji: '🍇', spokenHindi: 'अं से अंगूर! रसीले और मीठे अंगूर।', pronunciationGuide: 'Say "um" with a hum', group: HindiGroup.swar, cardColor: AppColors.violetPurple),
    HindiItem(symbol: 'अः', transliteration: 'aha', word: 'नमः', wordTranslit: 'Namah', englishMeaning: 'Greeting / Bow', emoji: '🙏', spokenHindi: 'अः खाली! बच्चों ताली बजाओ!', pronunciationGuide: 'Soft "aha" breath', group: HindiGroup.swar, cardColor: AppColors.aquaTeal),

    // व्यंजन (Vyanjan - Consonants)
    HindiItem(symbol: 'क', transliteration: 'ka', word: 'कबूतर', wordTranslit: 'Kabootar', englishMeaning: 'Pigeon', emoji: '🕊️', spokenHindi: 'क से कबूतर! कबूतर गुटर गूँ बोलता है।', pronunciationGuide: 'Like "k" in Kite', group: HindiGroup.vyanjan, cardColor: AppColors.skyBlue),
    HindiItem(symbol: 'ख', transliteration: 'kha', word: 'खरगोश', wordTranslit: 'Khargosh', englishMeaning: 'Rabbit', emoji: '🐰', spokenHindi: 'ख से खरगोश! खरगोश तेज़ उछलता है।', pronunciationGuide: 'Soft breathy "kh"', group: HindiGroup.vyanjan, cardColor: AppColors.berryPink),
    HindiItem(symbol: 'ग', transliteration: 'ga', word: 'गमला', wordTranslit: 'Gamla', englishMeaning: 'Flower Pot', emoji: '🪴', spokenHindi: 'ग से गमला! गमले में सुंदर फूल खिलते हैं।', pronunciationGuide: 'Like "g" in Go', group: HindiGroup.vyanjan, cardColor: AppColors.jungleGreen),
    HindiItem(symbol: 'घ', transliteration: 'gha', word: 'घर', wordTranslit: 'Ghar', englishMeaning: 'Home', emoji: '🏡', spokenHindi: 'घ से घर! प्यारा और सुरक्षित घर।', pronunciationGuide: 'Deep "gh" sound', group: HindiGroup.vyanjan, cardColor: AppColors.coralOrange),
    HindiItem(symbol: 'च', transliteration: 'cha', word: 'चाँद', wordTranslit: 'Chaand', englishMeaning: 'Moon', emoji: '🌙', spokenHindi: 'च से चाँद! रात को चाँद चमचम चमकता है।', pronunciationGuide: 'Like "ch" in Chair', group: HindiGroup.vyanjan, cardColor: AppColors.indigoBright),
    HindiItem(symbol: 'छ', transliteration: 'chha', word: 'छाता', wordTranslit: 'Chhata', englishMeaning: 'Umbrella', emoji: '☂️', spokenHindi: 'छ से छाता! बारिश में छाता बचाता है।', pronunciationGuide: 'Breathy "chh"', group: HindiGroup.vyanjan, cardColor: AppColors.orchidPurple),
    HindiItem(symbol: 'ज', transliteration: 'ja', word: 'जहाज़', wordTranslit: 'Jahaaz', englishMeaning: 'Ship', emoji: '🚢', spokenHindi: 'ज से जहाज़! पानी में तैरता बड़ा जहाज़।', pronunciationGuide: 'Like "j" in Jump', group: HindiGroup.vyanjan, cardColor: AppColors.royalBlue),
    HindiItem(symbol: 'ट', transliteration: 'ta', word: 'टमाटर', wordTranslit: 'Tamatar', englishMeaning: 'Tomato', emoji: '🍅', spokenHindi: 'ट से टमाटर! लाल लाल रसीला टमाटर।', pronunciationGuide: 'Crisp "t" in Toy', group: HindiGroup.vyanjan, cardColor: AppColors.crimsonRed),
    HindiItem(symbol: 'त', transliteration: 'tha/ta', word: 'तितली', wordTranslit: 'Titli', englishMeaning: 'Butterfly', emoji: '🦋', spokenHindi: 'त से तितली! रंग-बिरंगी प्यारी तितली।', pronunciationGuide: 'Soft tongue "t"', group: HindiGroup.vyanjan, cardColor: AppColors.magentaPink),
    HindiItem(symbol: 'द', transliteration: 'da', word: 'दवात', wordTranslit: 'Dawaat', englishMeaning: 'Inkpot', emoji: '🖋️', spokenHindi: 'द से दवात! लिखने के काम आती है।', pronunciationGuide: 'Soft "th" in That', group: HindiGroup.vyanjan, cardColor: AppColors.aquaTeal),
    HindiItem(symbol: 'न', transliteration: 'na', word: 'नल', wordTranslit: 'Nal', englishMeaning: 'Water Tap', emoji: '🚰', spokenHindi: 'न से नल! पानी बचाना अच्छी आदत है।', pronunciationGuide: 'Like "n" in Nest', group: HindiGroup.vyanjan, cardColor: AppColors.cyanMid),
    HindiItem(symbol: 'प', transliteration: 'pa', word: 'पतंग', wordTranslit: 'Patang', englishMeaning: 'Kite', emoji: '🪁', spokenHindi: 'प से पतंग! आसमान में उड़ती रंगीन पतंग।', pronunciationGuide: 'Like "p" in Park', group: HindiGroup.vyanjan, cardColor: AppColors.tangerineBright),
    HindiItem(symbol: 'फ', transliteration: 'pha', word: 'फल', wordTranslit: 'Phal', englishMeaning: 'Fruits', emoji: '🍓', spokenHindi: 'फ से फल! ताज़े फल हमें ताकत देते हैं।', pronunciationGuide: 'Like "ph" / "f"', group: HindiGroup.vyanjan, cardColor: AppColors.strawberryRed),
    HindiItem(symbol: 'ब', transliteration: 'ba', word: 'बंदर', wordTranslit: 'Bandar', englishMeaning: 'Monkey', emoji: '🐵', spokenHindi: 'ब से बंदर! नटखट बंदर पेड़ पर कूदता है।', pronunciationGuide: 'Like "b" in Ball', group: HindiGroup.vyanjan, cardColor: AppColors.siennaBrown),
    HindiItem(symbol: 'म', transliteration: 'ma', word: 'मछली', wordTranslit: 'Machhli', englishMeaning: 'Fish', emoji: '🐠', spokenHindi: 'म से मछली! मछली जल की रानी है।', pronunciationGuide: 'Like "m" in Moon', group: HindiGroup.vyanjan, cardColor: AppColors.skyBlueDark),
    HindiItem(symbol: 'र', transliteration: 'ra', word: 'रथ', wordTranslit: 'Rath', englishMeaning: 'Chariot', emoji: '🛞', spokenHindi: 'र से रथ! रथ के बड़े पहिए घूमते हैं।', pronunciationGuide: 'Like "r" in Rain', group: HindiGroup.vyanjan, cardColor: AppColors.amberGold),
    HindiItem(symbol: 'ल', transliteration: 'la', word: 'लट्टू', wordTranslit: 'Lattu', englishMeaning: 'Spinning Top', emoji: '🪀', spokenHindi: 'ल से लट्टू! गोल-गोल घूमता लट्टू।', pronunciationGuide: 'Like "l" in Lion', group: HindiGroup.vyanjan, cardColor: AppColors.emeraldMint),
    HindiItem(symbol: 'श', transliteration: 'sha', word: 'शेर', wordTranslit: 'Sher', englishMeaning: 'Lion', emoji: '🦁', spokenHindi: 'श से शेर! जंगल का राजा बहादुर शेर।', pronunciationGuide: 'Like "sh" in Ship', group: HindiGroup.vyanjan, cardColor: AppColors.lionManeLight),
    HindiItem(symbol: 'स', transliteration: 'sa', word: 'सूरज', wordTranslit: 'Sooraj', englishMeaning: 'Sun', emoji: '☀️', spokenHindi: 'स से सूरज! सूरज हमें रोशनी और गर्मी देता है।', pronunciationGuide: 'Like "s" in Sun', group: HindiGroup.vyanjan, cardColor: AppColors.marigold),
    HindiItem(symbol: 'ह', transliteration: 'ha', word: 'हाथी', wordTranslit: 'Haathi', englishMeaning: 'Elephant', emoji: '🐘', spokenHindi: 'ह से हाथी! हाथी की लंबी सूँड़ होती है।', pronunciationGuide: 'Like "h" in Hat', group: HindiGroup.vyanjan, cardColor: AppColors.royalBlue),

    // गिनती (Ginti 1-10)
    HindiItem(symbol: '१', transliteration: '1 • Ek', word: 'एक', wordTranslit: 'Ek', englishMeaning: 'One (1)', emoji: '🍎', spokenHindi: 'एक! एक मीठा सेब।', pronunciationGuide: 'Say "Ek"', group: HindiGroup.ginti, cardColor: AppColors.crimsonRed),
    HindiItem(symbol: '२', transliteration: '2 • Do', word: 'दो', wordTranslit: 'Do', englishMeaning: 'Two (2)', emoji: '🍌🍌', spokenHindi: 'दो! दो पीले केले।', pronunciationGuide: 'Say "Do"', group: HindiGroup.ginti, cardColor: AppColors.amberGold),
    HindiItem(symbol: '३', transliteration: '3 • Teen', word: 'तीन', wordTranslit: 'Teen', englishMeaning: 'Three (3)', emoji: '🍓🍓🍓', spokenHindi: 'तीन! तीन लाल स्ट्रॉबेरी।', pronunciationGuide: 'Say "Teen"', group: HindiGroup.ginti, cardColor: AppColors.berryPink),
    HindiItem(symbol: '४', transliteration: '4 • Chaar', word: 'चार', wordTranslit: 'Chaar', englishMeaning: 'Four (4)', emoji: '⭐⭐⭐⭐', spokenHindi: 'चार! चार चमकते तारे।', pronunciationGuide: 'Say "Chaar"', group: HindiGroup.ginti, cardColor: AppColors.indigoBright),
    HindiItem(symbol: '५', transliteration: '5 • Paanch', word: 'पाँच', wordTranslit: 'Paanch', englishMeaning: 'Five (5)', emoji: '🦋🦋🦋🦋🦋', spokenHindi: 'पाँच! पाँच रंगीन तितलियाँ।', pronunciationGuide: 'Say "Paanch"', group: HindiGroup.ginti, cardColor: AppColors.orchidPurple),
    HindiItem(symbol: '६', transliteration: '6 • Chhah', word: 'छह', wordTranslit: 'Chhah', englishMeaning: 'Six (6)', emoji: '🐸🐸🐸🐸🐸🐸', spokenHindi: 'छह! छह हरे मेंढक।', pronunciationGuide: 'Say "Chhah"', group: HindiGroup.ginti, cardColor: AppColors.jungleGreen),
    HindiItem(symbol: '७', transliteration: '7 • Saat', word: 'सात', wordTranslit: 'Saat', englishMeaning: 'Seven (7)', emoji: '🌈', spokenHindi: 'सात! इंद्रधनुष में सात रंग होते हैं।', pronunciationGuide: 'Say "Saat"', group: HindiGroup.ginti, cardColor: AppColors.skyBlue),
    HindiItem(symbol: '८', transliteration: '8 • Aath', word: 'आठ', wordTranslit: 'Aath', englishMeaning: 'Eight (8)', emoji: '🎈🎈🎈🎈🎈🎈🎈🎈', spokenHindi: 'आठ! आठ उड़ते गुब्बारे।', pronunciationGuide: 'Say "Aath"', group: HindiGroup.ginti, cardColor: AppColors.coralOrange),
    HindiItem(symbol: '९', transliteration: '9 • Nau', word: 'नौ', wordTranslit: 'Nau', englishMeaning: 'Nine (9)', emoji: '🐝🐝🐝🐝🐝🐝🐝🐝🐝', spokenHindi: 'नौ! नौ प्यारी मधुमक्खियाँ।', pronunciationGuide: 'Say "Nau"', group: HindiGroup.ginti, cardColor: AppColors.mangoOrange),
    HindiItem(symbol: '१०', transliteration: '10 • Das', word: 'दस', wordTranslit: 'Das', englishMeaning: 'Ten (10)', emoji: '🙌', spokenHindi: 'दस! हमारे दोनों हाथों में दस उंगलियाँ हैं।', pronunciationGuide: 'Say "Das"', group: HindiGroup.ginti, cardColor: AppColors.emeraldMint),

    // रंग व जानवर (Colors & Animals)
    HindiItem(symbol: 'लाल', transliteration: 'Laal', word: 'लाल रंग', wordTranslit: 'Laal Rang', englishMeaning: 'Red Color', emoji: '🔴', spokenHindi: 'लाल! सेब और टमाटर लाल होते हैं।', pronunciationGuide: 'Say "Laal"', group: HindiGroup.rangAnimals, cardColor: AppColors.crimsonRed),
    HindiItem(symbol: 'नीला', transliteration: 'Neela', word: 'नीला रंग', wordTranslit: 'Neela Rang', englishMeaning: 'Blue Color', emoji: '🔵', spokenHindi: 'नीला! आसमान और समुद्र नीले दिखते हैं।', pronunciationGuide: 'Say "Neela"', group: HindiGroup.rangAnimals, cardColor: AppColors.skyBlue),
    HindiItem(symbol: 'हरा', transliteration: 'Hara', word: 'हरा रंग', wordTranslit: 'Hara Rang', englishMeaning: 'Green Color', emoji: '🟢', spokenHindi: 'हरा! जंगल के पत्ते और तोता हरे होते हैं।', pronunciationGuide: 'Say "Hara"', group: HindiGroup.rangAnimals, cardColor: AppColors.jungleGreen),
    HindiItem(symbol: 'पीला', transliteration: 'Peela', word: 'पीला रंग', wordTranslit: 'Peela Rang', englishMeaning: 'Yellow Color', emoji: '🟡', spokenHindi: 'पीला! सूरज और केला पीला होता है।', pronunciationGuide: 'Say "Peela"', group: HindiGroup.rangAnimals, cardColor: AppColors.amberGold),
    HindiItem(symbol: 'मोर', transliteration: 'Mor', word: 'सुंदर मोर', wordTranslit: 'Sundar Mor', englishMeaning: 'Peacock', emoji: '🦚', spokenHindi: 'मोर! मोर बारिश में पंख फैलाकर नाचता है।', pronunciationGuide: 'Say "Mor"', group: HindiGroup.rangAnimals, cardColor: AppColors.aquaTeal),
    HindiItem(symbol: 'तोता', transliteration: 'Tota', word: 'हरा तोता', wordTranslit: 'Hara Tota', englishMeaning: 'Parrot', emoji: '🦜', spokenHindi: 'तोता! मीठा बोलने वाला हरा तोता।', pronunciationGuide: 'Say "Tota"', group: HindiGroup.rangAnimals, cardColor: AppColors.cloverGreen),
  ];
}
