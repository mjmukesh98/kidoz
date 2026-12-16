/// Centralized string constants for the entire Jungle Juniors application.
/// No hardcoded UI copy should live inside Views or ViewModels.
class AppStrings {
  AppStrings._();

  // ===========================================================================
  // App Identity & General
  // ===========================================================================
  static const String appName = 'Jungle Juniors';
  static const String appSubtitle = 'Little Explorers';
  static const String appFullTitle = '$appName – $appSubtitle';
  static const String appVersion = '1.0.0';
  static const String splashTagline = '✨ LITTLE EXPLORERS ✨';
  static const String splashLoading = 'Preparing your jungle adventure...';
  static const String defaultExplorerName = 'Maya';
  static const String fallbackExplorerName = 'Explorer';
  static const String playLabel = 'PLAY';
  static const String prevLabel = 'Prev';
  static const String nextLabel = 'Next';
  static const String clearLabel = 'Clear';
  static const String cancelLabel = 'Cancel';
  static const String unlockLabel = 'Unlock';
  static const String skipLabel = 'Skip';

  // ===========================================================================
  // Onboarding
  // ===========================================================================
  static const String onboardingSlide1Title = 'Meet Jungle Friends!';
  static const String onboardingSlide1Subtitle =
      'Play alongside Leo the Lion, Pip the Parrot & Bongo Monkey on magical islands!';
  static const String onboardingSlide2Title = 'Learn Through Games!';
  static const String onboardingSlide2Subtitle =
      'Master ABCs, numbers 1–100, colors, shapes, animals & puzzles with voice guidance!';
  static const String onboardingSlide3Title = 'Explore & Earn Stars!';
  static const String onboardingSlide3Subtitle =
      'Unlock treasure chests, collect shiny stars & level up across jungle islands!';
  static const String onboardingNext = 'Next Adventure';
  static const String onboardingStart = 'Get Started!';

  // ===========================================================================
  // Explorer Profile (Single Profile)
  // ===========================================================================
  static const String profilesTitle = 'Explorer Profile';
  static const String profilesVoiceHint =
      'Pick your jungle friend, enter your name, and choose your age group!';
  static const String profilesIntro =
      'Personalize your explorer profile for a tailored jungle adventure!';
  static const String profileBadge = 'MY EXPLORER';
  static const String pickFriendLabel = 'Pick Your Jungle Friend:';
  static const String explorerNameLabel = 'Explorer Name:';
  static const String explorerNameHint = 'e.g. Leo, Aarav, Emma';
  static const String ageGroupLabel = 'Age Group:';
  static const String saveProfileBtn = 'Save & Start Learning!';
  static String profileSavedSpeech(String name) =>
      'Awesome, $name! Your jungle adventure is ready!';

  static const List<String> ageGroups = [
    '2-3 yrs (Toddlers)',
    '4-5 yrs (Preschool)',
    '6-8 yrs (Early Learners)',
  ];

  static const List<String> supportedLanguages = [
    'English',
    'Hindi (हिन्दी)',
  ];

  /// Bilingual helper across English and Hindi UI modes.
  static String tr(bool isHindi, String en, String hi) => isHindi ? hi : en;

  static String categoryTitle(String id, String fallback, bool isHindi) {
    if (!isHindi) return fallback;
    switch (id) {
      case 'alphabet':
        return 'अंग्रेज़ी अक्षर (ABC)';
      case 'numbers':
        return 'गिनती (1–100)';
      case 'hindi':
        return 'हिंदी (हिन्दी)';
      case 'colors':
        return 'रंग (Colors)';
      case 'shapes':
        return 'आकार (Shapes)';
      case 'animals':
        return 'जानवर (Animals)';
      case 'fruits_vegetables':
        return 'फल और सब्ज़ियाँ';
      case 'birds':
        return 'पक्षी (Birds)';
      case 'body_parts':
        return 'शरीर के अंग';
      case 'vehicles':
        return 'वाहन (Vehicles)';
      case 'basic_words':
        return 'आसान शब्द';
      case 'phonics':
        return 'ध्वनियाँ (Phonics)';
      case 'rhymes':
        return 'कविताएँ (Rhymes)';
      case 'general_knowledge':
        return 'सामान्य ज्ञान';
      case 'basic_science':
        return 'मज़ेदार विज्ञान';
      case 'drawing':
        return 'चित्रकला (Drawing)';
      case 'memory_games':
        return 'मेमोरी खेल';
      case 'puzzles':
        return 'पहेलियाँ (Puzzles)';
      default:
        return fallback;
    }
  }

  static String categorySubtitle(String id, String fallback, bool isHindi) {
    if (!isHindi) return fallback;
    switch (id) {
      case 'alphabet':
        return 'A–Z कार्ड, लिखना और खेल';
      case 'numbers':
        return '1–100 गिनती, जोड़ और घटाव';
      case 'hindi':
        return 'स्वर, व्यंजन, गिनती व आवाज़';
      case 'colors':
        return '10 चमकीले रंग और खेल';
      case 'shapes':
        return '8 आकार पहचानें और मिलाएं';
      case 'animals':
        return 'जानवर और उनकी आवाज़ें';
      case 'fruits_vegetables':
        return 'ताज़े फल व सब्ज़ियाँ';
      case 'birds':
        return 'रंग-बिरंगे प्यारे पक्षी';
      case 'body_parts':
        return 'आँख, कान, हाथ और पैर';
      case 'vehicles':
        return 'कार, रेलगाड़ी और रॉकेट';
      case 'basic_words':
        return 'पहली बार पढ़ना सीखें';
      case 'phonics':
        return 'अक्षरों की आवाज़ सीखें';
      case 'rhymes':
        return 'साथ गाएं मज़ेदार कविताएँ';
      case 'general_knowledge':
        return 'हमारी दुनिया की रोचक बातें';
      case 'basic_science':
        return 'पौधे, ग्रह और मौसम';
      case 'drawing':
        return 'रंग भरें और स्टैम्प लगाएं';
      case 'memory_games':
        return 'कार्ड पलटें और जोड़ी बनाएं';
      case 'puzzles':
        return 'मज़ेदार जंगल पहेलियाँ';
      default:
        return fallback;
    }
  }

  // ===========================================================================
  // Home Dashboard
  // ===========================================================================
  static const String homeHeroBadge = 'JUNGLE JUNIORS';
  static const String homeWelcome = 'Hey Little Explorer!';
  static String homeReadyPrompt(String name) =>
      'Ready to play & learn with $name?';
  static String mascotGreetingSpeech(String name) =>
      'Hey Little Explorer $name! Let us learn something awesome today!';
  static const String dailyGoalTitle = '🎯 Daily Learning Goal';
  static String dailyGoalCounter(int done, int target) =>
      '$done/$target lessons';
  static String continueLearningLabel(String title) => 'Continue: $title';
  static const String overallProgressLabel = 'Overall Journey';
  static const String overallProgressLabelHi = 'कुल प्रगति';
  static String worldsMasteredSummary(int started, int total, int pct) =>
      '$started/$total Worlds • $pct% Mastered';
  static String worldsMasteredSummaryHi(int started, int total, int pct) =>
      '$started/$total दुनिया • $pct% पूर्ण';
  static const String adventureMapTitle = '3D Adventure Map';
  static String adventureMapSubtitle(int unlocked, int total) =>
      '$unlocked/$total Islands Unlocked • Tap to explore!';
  static String adventureMapSubtitleHi(int unlocked, int total) =>
      '$unlocked/$total द्वीप खुले • देखने के लिए टैप करें!';
  static const String miniGamesTitle = 'Mini Games';
  static const String miniGamesSubtitle = '10 Fun Games';
  static const String rewardsChestTitle = 'Rewards Chest';
  static String rewardsBadgesCount(int count) => '$count Badges Earned';
  static String rewardsBadgesCountHi(int count) => '$count बैज मिले';
  static const String dailyChallengeTitle = 'Daily Jungle Challenge';
  static const String dailyChallengeSubtitle =
      'Count the Jungle Fruits & win +5 Bonus Stars!';
  static const String learningWorldsTitle = '🌟 Learning Worlds';
  static const String learningWorldsTitleHi = '🌟 सीखने की दुनिया';
  static const String learningWorldsCount = '18 Adventures';
  static const String learningWorldsCountHi = '18 मज़ेदार पाठ';
  static const String voiceToggleEn = '🇬🇧 EN';
  static const String voiceToggleHi = '🇮🇳 हिन्दी';
  static const String homeWelcomeHi = 'नमस्ते छोटे खोजकर्ता!';
  static String homeReadyPromptHi(String name) =>
      '$name के साथ खेलने और सीखने के लिए तैयार?';
  static const String dailyGoalTitleHi = '🎯 आज का लक्ष्य';
  static String dailyGoalCounterHi(int done, int target) =>
      '$done/$target पाठ';
  static String continueLearningLabelHi(String title) => 'जारी रखें: $title';
  static String localizedVisitedTitle(
      String route, String fallback, bool isHindi) {
    if (!isHindi) return fallback;
    if (route.startsWith('/alphabet')) return categoryTitle('alphabet', fallback, true);
    if (route.startsWith('/numbers')) return categoryTitle('numbers', fallback, true);
    if (route.startsWith('/hindi')) return categoryTitle('hindi', fallback, true);
    if (route.startsWith('/colors-shapes?tab=1')) {
      return categoryTitle('shapes', fallback, true);
    }
    if (route.startsWith('/colors-shapes')) {
      return categoryTitle('colors', fallback, true);
    }
    if (route.startsWith('/animals?group=birds')) {
      return categoryTitle('birds', fallback, true);
    }
    if (route.startsWith('/animals')) return categoryTitle('animals', fallback, true);
    if (route.startsWith('/drawing')) return categoryTitle('drawing', fallback, true);
    if (route.startsWith('/mini-games')) return miniGamesTitleHi;
    if (route.startsWith('/adventure-map')) return adventureMapTitleHi;
    if (route.startsWith('/explore/')) {
      final id = route.replaceFirst('/explore/', '');
      return categoryTitle(id, fallback, true);
    }
    return fallback;
  }
  static const String adventureMapTitleHi = '3D जंगल मानचित्र';
  static const String miniGamesTitleHi = 'मज़ेदार खेल';
  static const String miniGamesSubtitleHi = '10 आसान खेल';
  static const String rewardsChestTitleHi = 'खज़ाना और इनाम';
  static const String dailyChallengeTitleHi = 'आज की जंगल चुनौती';
  static const String dailyChallengeSubtitleHi =
      'फल गिनें और +5 बोनस सितारे जीतें!';
  static const String hindiFeaturedTitle = 'हिंदी जंगल • Learn Hindi';
  static const String hindiFeaturedSubtitle =
      'अ आ इ • स्वर, व्यंजन, गिनती व बोलती आवाज़';
  static const String tapToPlayBadge = 'Tap to Play';
  static const String newBadge = 'New!';
  static const String newBadgeHi = 'नया!';

  // ===========================================================================
  // Adventure Map
  // ===========================================================================
  static const String mapTitle = 'Adventure Map';
  static const String mapVoiceHint =
      'Tap any floating jungle island to begin your adventure!';
  static String zoneLockedSnack(int reqStars, String zoneName, int curStars) =>
      'Collect $reqStars ⭐ to unlock $zoneName! (You have $curStars ⭐)';
  static String zoneLockedSpeech(int reqStars, String zoneName) =>
      'Earn $reqStars stars to unlock $zoneName!';
  static String zoneWelcomeSpeech(String zoneName) => 'Welcome to $zoneName!';
  static String zoneGuideLabel(String mascotName) => 'Guide: $mascotName';
  static String zoneRewardLabel(String reward) => '🎁 Zone Reward: $reward';
  static String enterZoneButton(String zoneName) => 'Enter $zoneName!';
  static String unlockAtStarsLabel(int stars) => 'Unlock at $stars ⭐';
  static String earnMoreStarsLabel(int remaining) => 'Earn $remaining more ⭐';

  // ===========================================================================
  // Alphabet Module
  // ===========================================================================
  static const String alphabetTitle = 'ABC Forest';
  static const String alphabetVoiceHint =
      'Tap any letter to hear its sound, trace it, or play games!';
  static const String alphabetTabLearn = 'Learn A–Z';
  static const String alphabetTabTrace = 'Trace';
  static const String alphabetTabMatch = 'Match';
  static const String alphabetTabMissing = 'Missing';
  static const String alphabetLearnedAgain = 'Learned! +1 ⭐';
  static const String alphabetMarkLearned = 'Mark Learned +3 ⭐';
  static String alphabetTracePrompt(String letter) =>
      'Trace the letter "$letter" with your finger!';
  static const String alphabetTraceFinish = 'Awesome! +4 ⭐';
  static const String alphabetQuizPrompt = 'Which starts with...';
  static const String alphabetQuizSub = 'Tap the matching card!';
  static const String alphabetMissingTitle = 'Fill in the Missing Letter!';
  static const String alphabetMissingTap = 'Tap the missing letter:';
  static const String tapCardToHear = 'Tap card to hear 🔊';
  static const String traceGuideHint =
      '✨ Trace slowly inside the faint letter!';
  static String traceKeepGoing(String target) =>
      '💡 Keep going! Trace more of "$target" slowly!';
  static String traceKeepGoingHi(String target) =>
      '💡 जारी रखें! "$target" को थोड़ा और पूरा ट्रेस करें!';
  static String traceAlmostDone(String target) =>
      '🌟 Nice start! Finish tracing "$target"!';
  static String traceAlmostDoneHi(String target) =>
      '🌟 बहुत अच्छा! "$target" को पूरा करें!';
  static const String traceReadyToFinish =
      '✅ Awesome tracing! Tap the green button for stars! ⭐';
  static const String traceReadyToFinishHi =
      '✅ शानदार! सितारे पाने के लिए हरे बटन पर टैप करें! ⭐';
  static const String traceTooShortHint =
      'Try tracing a little more before finishing!';
  static const String traceTooShortHintHi =
      'पूरा करने से पहले थोड़ा और ट्रेस करें!';
  static const String drawingCanvasHint =
      '🎨 Pick a color and draw freely, or tap a stamp!';
  static const String drawingCanvasHintHi =
      '🎨 रंग चुनकर चित्र बनाएं, या कोई स्टैंप लगाएं!';
  static String drawingStampActiveHint(String emoji) =>
      'Tap anywhere on the canvas to place $emoji!';
  static String drawingStampActiveHintHi(String emoji) =>
      '$emoji लगाने के लिए कैनवास पर कहीं भी टैप करें!';
  static const String matchHintBanner =
      '💡 Look at the picture and listen to its starting sound!';
  static const String matchSuccessBanner = '🌟 Awesome match! You got it!';
  static const String matchTryAgainBanner =
      '💫 Good try! Listen closely to the first letter!';

  // ===========================================================================
  // Numbers Module
  // ===========================================================================
  static const String numbersTitle = 'Number Mountain';
  static const String numbersVoiceHint =
      'Explore numbers 1 to 100, trace digits, and count!';
  static const String numbersTab100 = '1–100';
  static const String numbersTabTrace = 'Trace';
  static const String numbersTabMath = '+ / −';
  static const String numbersTabCount = 'Count';
  static String numberKnowButton(int n) => 'I Know Number $n! +2 ⭐';
  static const String numbersFinishTrace = 'Finish Trace +3 ⭐';
  static const String numbersAddTitle = 'Jungle Addition ➕';
  static const String numbersSubTitle = 'Jungle Subtraction ➖';
  static const String numbersMathWin = '🌟 Super Math Explorer!';
  static const String numbersMathRetry = 'Try counting the fruits again!';
  static String numbersCountPrompt(String emoji) =>
      'How many $emoji do you see?';
  static const String numbersTensOnesHint =
      'Each golden block = 10 • Count singles one by one!';
  static const String numbersCountSuccess = '🌟 Super counting! Well done!';
  static const String numbersCountRetry = '💡 Count each item slowly 1, 2, 3...';

  // ===========================================================================
  // Colors & Shapes Module
  // ===========================================================================
  static const String colorsShapesTitle = 'Colors & Shapes';
  static const String colorsShapesVoiceHint =
      'Tap colors and shapes to hear their names and play!';
  static const String colorsTab = 'Colors';
  static const String shapesTab = 'Shapes';
  static const String dragDropTab = 'Drag & Drop';
  static const String quizTab = 'Quiz';
  static const String dragShapePrompt =
      'Drag each 3D Shape to its matching outline!';
  static String tapColorQuizPrompt(String colorName) =>
      'Tap the $colorName Splash!';

  // ===========================================================================
  // Animals Module
  // ===========================================================================
  static const String animalsTitle = 'Animal Kingdom';
  static const String animalsVoiceHint =
      'Tap any animal to hear its sound and fun jungle fact!';
  static const String animalsExploreBtn = 'Explore';
  static const String animalsQuizBtn = 'Animal Quiz';
  static const String animalsAllChip = 'All Animals';
  static const String animalsSoundPrompt = 'Who makes this sound?';

  // ===========================================================================
  // Category Explorer & Drawing Studio
  // ===========================================================================
  static const String explorerLearnBtn = 'Learn Cards';
  static const String explorerQuizBtn = 'Quick Quiz';
  static const String drawingTitle = 'Jungle Art Studio';
  static const String drawingVoiceHint =
      'Pick colors or cute stamps and draw your masterpiece!';
  static const String drawingStampsLabel = 'Stamps: ';
  static const String drawingSaveBtn = 'Save Art +4 ⭐';
  static const String drawingSavedSpeech =
      'What a wonderful jungle masterpiece!';

  // ===========================================================================
  // Mini-Games Hub & Play
  // ===========================================================================
  static const String arcadeTitle = 'Jungle Arcade';
  static const String arcadeVoiceHint =
      'Pick any fun mini-game to play and win stars!';
  static const String gameMatchAlphabetTitle = 'Match Alphabet';
  static const String gameMatchAlphabetSub = 'Pair letters & pictures';
  static const String gameCountFruitsTitle = 'Count the Fruits';
  static const String gameCountFruitsSub = 'How many yummy fruits?';
  static const String gameFindAnimalTitle = 'Find the Animal';
  static const String gameFindAnimalSub = 'Spot the jungle friend';
  static const String gameColorMatchTitle = 'Color Matching';
  static const String gameColorMatchSub = 'Match rainbow splashes';
  static const String gameShapeSortTitle = 'Shape Sorting';
  static const String gameShapeSortSub = 'Sort shapes by sides';
  static const String gameMemoryTitle = 'Memory Cards';
  static const String gameMemorySub = 'Flip & pair animals';
  static const String gameDragPuzzleTitle = 'Drag & Drop Puzzle';
  static const String gameDragPuzzleSub = 'Build the jungle scene';
  static const String gameOddOneTitle = 'Find Odd One';
  static const String gameOddOneSub = 'Spot what is different';
  static const String gameMissingNumTitle = 'Missing Number';
  static const String gameMissingNumSub = 'Complete number steps';
  static const String gameWordMatchTitle = 'Word Matching';
  static const String gameWordMatchSub = 'Connect word to picture';
  static const String gameFeedbackCorrect = '🌟 Great job! +20 pts';
  static const String gameFeedbackRetry =
      '💫 Good try! Let’s check another one!';
  static String gameLevelLabel(int level) => 'Level $level';
  static String gameRoundLabel(int round, int total) => 'Round $round/$total';
  static String gameScoreLabel(int score) => 'Score: $score';
  static String gameLevelComplete(int level) => 'Level $level Complete!';
  static String gameSummaryLine(int score) =>
      'Score: $score • +4 Stars Earned ⭐';
  static String gameNextLevel(int level) =>
      'Next Level ($level → ${level + 1})';
  static const String gameBackToArcade = 'Back to Arcade';
  static const String memoryInstruction =
      'Tap cards to flip and find matching jungle animal pairs!';
  static const String dragPuzzleInstruction =
      'Drag each puzzle piece to its matching jungle spot!';

  // ===========================================================================
  // Rewards & Achievements
  // ===========================================================================
  static const String rewardsTitle = 'Rewards & Badges';
  static const String rewardsVoiceHint =
      'Open treasure chests, claim daily rewards, and meet unlocked animal friends!';
  static const String rewardsStarsLabel = 'Stars';
  static const String rewardsDiamondsLabel = 'Diamonds';
  static const String rewardsStreakLabel = 'Streak';
  static String explorerLevelTitle(int lv) => 'Explorer Level $lv';
  static String starsToNextLevel(int remaining) => '$remaining ⭐ to next level';
  static const String chestOpenedTitle = 'Woohoo! +8 ⭐ & +5 💎!';
  static const String chestClosedTitle = 'Jungle Treasure Chest';
  static String chestsOpenedCount(int count) => 'Chests opened: $count';
  static const String openChestBtn = 'Open Treasure Chest!';
  static const String chestOpenedSpeech =
      'Treasure chest opened! You won 8 stars and 5 diamonds!';
  static const String dailyBonusTitle = 'Daily Explorer Bonus';
  static const String dailyBonusSub = '+10 Stars & +3 Diamonds';
  static const String claimedBtn = 'Claimed';
  static const String claimBtn = 'Claim!';
  static const String companionsHeading = '🦁 Animal Companions';
  static const String badgesHeading = '🏅 Achievement Badges';

  // ===========================================================================
  // Settings
  // ===========================================================================
  static const String settingsTitle = 'Settings';
  static const String settingsVoiceHint =
      'Adjust sound, music, language, and explorer profile!';
  static const String settingsAudioHeader = '🔊 Audio & Voice';
  static const String soundEffectsLabel = 'Sound Effects';
  static const String soundEffectsSub = 'Button pops, chimes & celebrations';
  static const String bgMusicLabel = 'Background Jungle Music';
  static const String bgMusicSub = 'Gentle melodic jungle loop';
  static const String voicePronunciationLabel = 'Voice Pronunciation';
  static const String voicePronunciationSub = 'Spoken words, phonics & hints';
  static const String settingsLangHeader = '🌍 Language & Alerts';
  static const String voiceLanguageLabel = 'Learning Voice Language';
  static const String dailyRemindersLabel = 'Daily Learning Reminders';
  static const String profileMgmtTitle = 'Explorer Profile';
  static const String resetProgressTitle = 'Start Fresh (Reset Progress)';
  static const String resetProgressTitleHi = 'शुरुआत से करें (प्रगति रीसेट)';
  static const String resetProgressSub = 'Clear all stars, badges & lesson progress';
  static const String resetProgressSubHi = 'सभी सितारे, बैज और पाठ प्रगति साफ़ करें';
  static const String resetDialogTitle = 'Reset All Progress?';
  static const String resetDialogTitleHi = 'सारी प्रगति रीसेट करें?';
  static const String resetDialogBody =
      'This will reset your stars, badges, and lesson progress back to 0 so you can start from scratch.';
  static const String resetDialogBodyHi =
      'इससे आपके सभी सितारे, बैज और पाठ की प्रगति 0 हो जाएगी ताकि आप फिर से शुरुआत कर सकें।';
  static const String resetConfirmBtn = 'Reset to 0';
  static const String resetConfirmBtnHi = 'रीसेट करें';
  static const String resetCancelBtn = 'Cancel';
  static const String resetCancelBtnHi = 'रद्द करें';
  static const String resetDoneSnack = 'Progress reset to 0! Ready to start fresh.';
  static const String resetDoneSnackHi = 'प्रगति 0 हो गई! नई शुरुआत के लिए तैयार।';
  static const String aboutTitle = '🌴 About $appName';
  static const String aboutVersionLine = '$appSubtitle • Version $appVersion';
  static const String aboutPromise =
      '100% Kid-Safe Design: Zero advertisements, no open chat, no external links, and full offline learning support.';

  // ===========================================================================
  // Hindi Module (हिन्दी जंगल)
  // ===========================================================================
  static const String hindiTitle = 'हिंदी जंगल • Hindi';
  static const String hindiVoiceHint =
      'नमस्ते छोटे खोजकर्ता! किसी भी अक्षर या शब्द पर टैप करें और हिंदी में सुनें!';
  static const String hindiLearnTab = 'सीखें • Learn';
  static const String hindiQuizTab = 'खेल • Quiz';
  static const String hindiListenBtn = 'हिंदी में सुनें';
  static const String hindiTapWordHint = '🔊 सुनने के लिए कार्ड पर टैप करें';
  static const String hindiMarkLearned = 'सीख लिया! +3 ⭐';
  static const String hindiLearnedAgain = 'शाबाश! +1 ⭐';
  static const String hindiQuizPrompt = 'सुनें और सही कार्ड चुनें! 🔊';
  static const String hindiQuizListenAgain = 'फिर से सुनें';
  static const String hindiQuizCorrect = '🎉 शाबाश! बिल्कुल सही जवाब!';
  static const String hindiQuizRetry = '💫 फिर से कोशिश करें! ध्यान से सुनें।';
  static const String hindiVoiceEnabledSpeech = 'नमस्ते! हिंदी आवाज़ चालू है।';
  static const String englishVoiceEnabledSpeech =
      'English voice is now active!';
  static const String explorerTapToHear = 'Tap card to hear 🔊';
  static const String explorerQuizCorrect = '🌟 Awesome! That is correct!';
  static const String explorerQuizRetry = '💡 Try another card!';
  static const String shapesSidesUnit = 'sides';
  static const String shapesRoundBadge = 'Round & Smooth';
}
