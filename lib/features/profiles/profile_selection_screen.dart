import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_mascot.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../data/services/audio_service.dart';
import 'view_model/profiles_view_model.dart';

class ProfileSelectionScreen extends StatefulWidget {
  const ProfileSelectionScreen({super.key});

  @override
  State<ProfileSelectionScreen> createState() => _ProfileSelectionScreenState();
}

class _ProfileSelectionScreenState extends State<ProfileSelectionScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final vm = context.read<ProfilesViewModel>();
    vm.syncDraftFromProfile();
    _nameController = TextEditingController(text: vm.draftName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveAndContinue() async {
    final profilesVm = context.read<ProfilesViewModel>();
    final audio = context.read<JungleAudioService>();

    profilesVm.setDraftName(_nameController.text);
    await profilesVm.saveDraft();

    audio.playCorrect();
    audio.speak(AppStrings.profileSavedSpeech(profilesVm.profile.name));

    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfilesViewModel>();

    return Scaffold(
      body: JungleBackground(
        child: Column(
          children: [
            const JungleTopBar(
              title: AppStrings.profilesTitle,
              speakHint: AppStrings.profilesVoiceHint,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
                children: [
                  Text(
                    AppStrings.profilesIntro,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body(color: AppColors.deepForest),
                  ),
                  const SizedBox(height: 14),
                  JungleCard(
                    gradient: AppColors.emeraldGradient,
                    shadowColor: AppColors.deepForest,
                    borderColor: AppColors.pureWhite,
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.pureWhite.withValues(alpha: 0.25),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.pureWhite,
                              width: 2.5,
                            ),
                          ),
                          child: JungleMascot(
                            speciesId: vm.draftAvatarId,
                            size: 82,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.sunshineYellow,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  AppStrings.profileBadge,
                                  style: AppTextStyles.bodySmall(
                                      color: AppColors.deepForest),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                vm.draftPreviewName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.displayMedium(
                                    color: AppColors.pureWhite),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                vm.draftAgeGroup,
                                style: AppTextStyles.bodySmall(
                                  color: AppColors.pureWhite
                                      .withValues(alpha: 0.92),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  JungleCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppStrings.pickFriendLabel,
                            style: AppTextStyles.title()),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 86,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: AppConstants.avatarIds.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 10),
                            itemBuilder: (_, i) {
                              final id = AppConstants.avatarIds[i];
                              final active = id == vm.draftAvatarId;
                              return GestureDetector(
                                onTap: () {
                                  context
                                      .read<JungleAudioService>()
                                      .playClick();
                                  vm.setDraftAvatar(id);
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppColors.sunshineYellow
                                        : AppColors.softCream,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: active
                                          ? AppColors.coralOrange
                                          : AppColors.cloudGrey,
                                      width: active ? 3.5 : 2,
                                    ),
                                  ),
                                  child: JungleMascot(
                                    speciesId: id,
                                    size: 64,
                                    animate: active,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(AppStrings.explorerNameLabel,
                            style: AppTextStyles.title()),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _nameController,
                          onChanged: vm.setDraftName,
                          style: AppTextStyles.headline(),
                          decoration: InputDecoration(
                            hintText: AppStrings.explorerNameHint,
                            filled: true,
                            fillColor: AppColors.softCream,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(AppStrings.ageGroupLabel,
                            style: AppTextStyles.title()),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: AppConstants.ageGroups.map((age) {
                            final selected = age == vm.draftAgeGroup;
                            return ChoiceChip(
                              label: Text(age),
                              selected: selected,
                              selectedColor: AppColors.jungleGreen,
                              labelStyle: AppTextStyles.bodySmall(
                                color: selected
                                    ? AppColors.pureWhite
                                    : AppColors.textDark,
                              ),
                              onSelected: (_) => vm.setDraftAgeGroup(age),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  JungleButton(
                    width: double.infinity,
                    label: AppStrings.saveProfileBtn,
                    emoji: '🌴',
                    onPressed: _saveAndContinue,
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
