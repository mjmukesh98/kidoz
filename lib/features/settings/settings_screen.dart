import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/jungle_app_logo.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../profiles/view_model/profiles_view_model.dart';
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/settings_view_model.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmReset(BuildContext context, bool isHindi) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          AppStrings.tr(
            isHindi,
            AppStrings.resetDialogTitle,
            AppStrings.resetDialogTitleHi,
          ),
          style: AppTextStyles.headline(color: AppColors.deepForest),
        ),
        content: Text(
          AppStrings.tr(
            isHindi,
            AppStrings.resetDialogBody,
            AppStrings.resetDialogBodyHi,
          ),
          style: AppTextStyles.body(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              AppStrings.tr(
                isHindi,
                AppStrings.resetCancelBtn,
                AppStrings.resetCancelBtnHi,
              ),
              style: AppTextStyles.title(color: AppColors.textMuted),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.coralRed,
              foregroundColor: AppColors.pureWhite,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              AppStrings.tr(
                isHindi,
                AppStrings.resetConfirmBtn,
                AppStrings.resetConfirmBtnHi,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await context.read<ProgressViewModel>().resetProgress();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.jungleGreen,
        content: Text(
          AppStrings.tr(
            isHindi,
            AppStrings.resetDoneSnack,
            AppStrings.resetDoneSnackHi,
          ),
          style: AppTextStyles.body(color: AppColors.pureWhite),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settingsVm = context.watch<SettingsViewModel>();
    final settings = settingsVm.settings;
    final isHindi = settingsVm.isHindiMode;
    final profile = context.watch<ProfilesViewModel>().profile;

    final currentLang = AppConstants.supportedLanguages.contains(settings.language)
        ? settings.language
        : AppConstants.supportedLanguages.first;

    return Scaffold(
      body: JungleBackground(
        child: Column(
          children: [
            JungleTopBar(
              title: AppStrings.tr(isHindi, AppStrings.settingsTitle, 'सेटिंग्स'),
              speakHint: AppStrings.tr(
                isHindi,
                AppStrings.settingsVoiceHint,
                'यहाँ से आवाज़, संगीत और भाषा बदलें!',
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                children: [
                  JungleCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.tr(
                            isHindi,
                            AppStrings.settingsAudioHeader,
                            '🔊 ध्वनि और आवाज़',
                          ),
                          style: AppTextStyles.headline(
                              color: AppColors.deepForest),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.soundEffectsLabel,
                              'ध्वनि प्रभाव (SFX)',
                            ),
                            style: AppTextStyles.title(),
                          ),
                          subtitle: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.soundEffectsSub,
                              'बटन और जीत की आवाज़ें',
                            ),
                            style: AppTextStyles.bodySmall(),
                          ),
                          value: settings.soundEffectsEnabled,
                          activeThumbColor: AppColors.jungleGreen,
                          onChanged: settingsVm.toggleSound,
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.bgMusicLabel,
                              'जंगल पृष्ठभूमि संगीत',
                            ),
                            style: AppTextStyles.title(),
                          ),
                          subtitle: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.bgMusicSub,
                              'बच्चों के लिए मधुर संगीत',
                            ),
                            style: AppTextStyles.bodySmall(),
                          ),
                          value: settings.backgroundMusicEnabled,
                          activeThumbColor: AppColors.jungleGreen,
                          onChanged: settingsVm.toggleMusic,
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.voicePronunciationLabel,
                              'बोलकर सिखाएं (Voice)',
                            ),
                            style: AppTextStyles.title(),
                          ),
                          subtitle: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.voicePronunciationSub,
                              'शब्दों और अक्षरों का सही उच्चारण',
                            ),
                            style: AppTextStyles.bodySmall(),
                          ),
                          value: settings.voiceGuidanceEnabled,
                          activeThumbColor: AppColors.jungleGreen,
                          onChanged: settingsVm.toggleVoice,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  JungleCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.tr(
                            isHindi,
                            AppStrings.settingsLangHeader,
                            '🌍 भाषा चुनें (English / हिन्दी)',
                          ),
                          style: AppTextStyles.headline(
                              color: AppColors.deepForest),
                        ),
                        const SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          initialValue: currentLang,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: AppStrings.tr(
                              isHindi,
                              AppStrings.voiceLanguageLabel,
                              'ऐप और आवाज़ की भाषा',
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          items: AppConstants.supportedLanguages
                              .map((l) => DropdownMenuItem(
                                    value: l,
                                    child: Text(l, style: AppTextStyles.body()),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              settingsVm.setLanguage(val);
                            }
                          },
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            AppStrings.tr(
                              isHindi,
                              AppStrings.dailyRemindersLabel,
                              'दैनिक सीखने का रिमाइंडर',
                            ),
                            style: AppTextStyles.title(),
                          ),
                          value: settings.notificationsEnabled,
                          activeThumbColor: AppColors.jungleGreen,
                          onChanged: settingsVm.toggleNotifications,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  JungleCard(
                    onTap: () => context.push('/profiles'),
                    child: Row(
                      children: [
                        const Text('👶', style: TextStyle(fontSize: 32)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.tr(
                                  isHindi,
                                  AppStrings.profileMgmtTitle,
                                  'खोजकर्ता प्रोफ़ाइल',
                                ),
                                style: AppTextStyles.title(),
                              ),
                              Text('${profile.name} (${profile.ageGroup})',
                                  style: AppTextStyles.bodySmall()),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded,
                            color: AppColors.deepForest),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  JungleCard(
                    borderColor: AppColors.coralOrange,
                    onTap: () => _confirmReset(context, isHindi),
                    child: Row(
                      children: [
                        const Text('🔄', style: TextStyle(fontSize: 30)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.tr(
                                  isHindi,
                                  AppStrings.resetProgressTitle,
                                  AppStrings.resetProgressTitleHi,
                                ),
                                style: AppTextStyles.title(
                                    color: AppColors.coralRed),
                              ),
                              Text(
                                AppStrings.tr(
                                  isHindi,
                                  AppStrings.resetProgressSub,
                                  AppStrings.resetProgressSubHi,
                                ),
                                style: AppTextStyles.bodySmall(),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.restart_alt_rounded,
                            color: AppColors.coralRed),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  JungleCard(
                    backgroundColor: AppColors.warmCream,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const JungleAppLogo(size: 56, animate: false),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(AppStrings.aboutTitle,
                                  style: AppTextStyles.headline(
                                      color: AppColors.deepForest)),
                              const SizedBox(height: 4),
                              Text(
                                AppStrings.aboutVersionLine,
                                style: AppTextStyles.body(),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                AppStrings.aboutPromise,
                                style: AppTextStyles.bodySmall(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
