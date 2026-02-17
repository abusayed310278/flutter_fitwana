import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/onboarding/models/onboarding_models.dart';
import 'package:fitwnata_app/localization/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

// --- Placeholder for your LoginScreen ---
// Make sure this path is correct for your project structure
import 'package:fitwnata_app/features/auth/views/login_screen.dart';
import '../controllers/onboarding_api_controller.dart';

// -----------------------------------------


// --- CONSTANTS FOR STYLING ---


// --- MAIN ONBOARDING FLOW WIDGET ---

class OnboardingFlowScreen extends StatelessWidget {
   OnboardingFlowScreen({Key? key}) : super(key: key);
  final OnboardingApiController controller = Get.put(OnboardingApiController());

  @override
  Widget build(BuildContext context) {
    // controller.loadOnboardingQuestions();
    return Obx(() {
      return  PopScope(
        canPop: false,
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: controller.currentStep.value == 0 ? Colors.black : AppColors.white,
          appBar: controller.currentStep.value == 0
              ? null
              : AppBar(
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: const Text('Onboarding', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            automaticallyImplyLeading: false,
          ),
          body: controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : _buildCurrentStep(context),
          bottomNavigationBar: controller.currentStep.value == 9
              ? _buildFinishButton(controller)
              : _buildBottomNavBar(controller),
        ),
      );
    });
  }

   Widget _buildCurrentStep(BuildContext context) {
     final questions = controller.questions;

     if (questions.isEmpty) {
       return const Center(child: CircularProgressIndicator());
     }

     var step = controller.currentStep.value;

     // ✅ If current step points to "gender", skip it (we already handled it with username)
     if (questions[step].id == "gender") {
       step++; // move to the next question
       controller.currentStep.value = step;
     }
      if (questions[step].id == "weekly_training_objective") {
        step++; // move to the next question
        controller.currentStep.value = step;
     }
     if (questions[step].id == "equipment_availability") {
       step++; // move to the next question
       controller.currentStep.value = step;
     }

     // if (step >= questions.length) {
     //   return const Center(child: Text("All questions completed!"));
     // }

     final question = questions[step];
     print("Current step: $step → ${question.id}");

     // ✅ username + gender handled together
     if (question.id == "username"||question.id == "gender") {
       final genderQuestion = questions.firstWhereOrNull((q) => q.id == "gender");
       return _buildUsernameGenderScreen(
         context,
         controller,
         question,
         genderQuestion,
       );
     }

     // ✅ Normal cases
     if (question.id == "preferred_workout_types" || question.id == "fitness_goals") {
       return _buildFitnessInfoScreen(controller, question);
     } else if (question.id == "health_conditions") {
       return _buildHealthConditionsScreen(controller, question);
     } else if (question.id == "training_location") {
       return _buildTrainingPreferenceScreen(controller, question);
     } else if (question.id == "training_level") {
       return _buildTrainingLevelScreen(controller, question);
     }   else if (question.id == "nutrition_knowledge_level") {
       return _buildNutritionKnowledgeScreen(controller, question);
     }else {
       return Center(child: Text("Unsupported question: ${question.id}"));
     }
   }
   Widget _buildUsernameGenderScreen(
       BuildContext context,
       OnboardingApiController controller,
       OnboardingQuestion usernameQuestion,
       OnboardingQuestion? genderQuestion,
       ) {
     return Stack(
       fit: StackFit.expand,
       children: [
         Container(
           color: Colors.black.withOpacity(0.7),
           child: Image.asset('assets/images/nata_pic.jpg', fit: BoxFit.cover),
         ),
         Container(
           decoration: BoxDecoration(
             gradient: LinearGradient(
               colors: [Colors.black.withOpacity(0.8), Colors.transparent, Colors.black.withOpacity(0.9)],
               stops: const [0.0, 0.4, 1.0],
               begin: Alignment.topCenter,
               end: Alignment.bottomCenter,
             ),
           ),
         ),
         Padding(
           padding: const EdgeInsets.all(24.0),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               SizedBox(height: context.height / 100 * 5),

               // ✅ Username input
               Text(usernameQuestion.title, style: const TextStyle(color: Colors.white, fontSize: 18)),
               const SizedBox(height: 12),
               TextField(
                 style: const TextStyle(color: Colors.black),
                 onChanged: controller.updateUsername,
                 decoration: InputDecoration(
                   hintText: LangKeys.enterYourName.tr.capitalize.toString(),
                   filled: true,
                   fillColor: Colors.white,
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(16),
                     borderSide: BorderSide.none,
                   ),
                 ),
               ),

               const SizedBox(height: 24),

               // ✅ Gender options (if available)
               if (genderQuestion != null && (genderQuestion.options ?? []).isNotEmpty)
                 Expanded(
                   child: Center(
                     child: Column(
                       children: genderQuestion.options!.map((opt) {
                         final icon = opt.toLowerCase() == genderQuestion.options!.first.toString().toLowerCase()
                             ? Icons.male
                             : opt.toLowerCase() == genderQuestion.options![1].toString().toLowerCase()
                             ? Icons.female
                             : Icons.person;

                         return Padding(
                           padding: const EdgeInsets.only(bottom: 10),
                           child: Obx(() => _GenderSelector(
                             label: opt.capitalize.toString(),
                             icon: icon,
                             isSelected: controller.selectedGender.value == opt,
                             onTap: () => controller.updateGender(opt),
                           )),
                         );
                       }).toList(),
                     ),
                   ),
                 ),

               const SizedBox(height: 16),
               Center(
                 child:  Text(
                  LangKeys.letsGetStart.tr.capitalize.toString(),
                   style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                 ),
               ),
               const SizedBox(height: 8),
                Text(
                 LangKeys.createYourProfileToBeginYourPersonalizedWellnessJourney.tr.capitalize.toString(),

                 textAlign: TextAlign.center,
                 style: TextStyle(color: Colors.white70, fontSize: 16),
               ),
             ],
           ),
         ),
       ],
     );
   }



   Widget _buildFitnessInfoScreen(OnboardingApiController controller, OnboardingQuestion question) {
     return _OnboardingPage(
       title: question.id == "fitness_goals"
           ? LangKeys.tellUsAboutYourFitnessGoals.tr.capitalize.toString()
           : LangKeys.whatKindOfWorkoutsDoYouPrefer.tr.capitalize.toString(),
       subtitle: question.id == "fitness_goals"
           ? LangKeys.chooseTheGoalsThatBestDescribeWhatYourWantToAchieve.tr.capitalize.toString()
           : LangKeys.pickTheTypesOfWorkoutYouEnjoyTheMost.tr.capitalize.toString(),

       child: Column(
         children: [
           GridView.builder(
             shrinkWrap: true,
             physics: const NeverScrollableScrollPhysics(),
             itemCount: (question.options ?? []).length,
             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
               crossAxisCount: 2,
               crossAxisSpacing: 16,
               mainAxisSpacing: 16,
               childAspectRatio: 1.1,
             ),
             itemBuilder: (context, index) {
               final opt = question.options![index];
               final icon = _getIconForOption(opt); // 🔥 map to icons
               return Obx(() => _SelectableCard(
                 text: opt.capitalize!,
                 icon: icon,
                 containerVersion: "V1",
                 isSelected: question.id == "preferred_workout_types"
                     ? controller.selectedWorkouts.contains(opt)
                     : controller.selectedFitnessGoals.contains(opt),
                 onTap: () {
                   if (question.id == "preferred_workout_types") {
                     controller.toggleWorkout(opt);
                   } else {
                     controller.toggleFitnessGoal(opt);
                   }
                 },
               ));
             },
           ),
         ],
       ),
     );
   }

// 🔥 helper: map string -> icon
  IconData _getIconForOption(String opt) {
    switch (opt.toLowerCase()) {
      case "abs": return Icons.fitness_center;
      case "cardio": return Icons.directions_run;
      case "strength": return Icons.fitness_center_outlined;
      case "toning": return Icons.waves;
      case "flexibility": return Icons.self_improvement;
      case "home": return Icons.home;
      case "gym": return Icons.sports_gymnastics;
      case "yoga": return Icons.self_improvement;
      case "outdoors": return Icons.camera_outdoor;
      case "endurance": return Icons.timer;
      case "weight_loss": return Icons.trending_down;
      case "muscle_gain": return Icons.fitness_center;
      case "general_fitness": return Icons.favorite;
      default: return Icons.check_circle_outline;
    }
  }

  Widget _buildHealthConditionsScreen(OnboardingApiController controller, OnboardingQuestion question) {
    return _OnboardingPage(
      title: question.title,
      child: Obx(() {
        final selected = controller.selectedHealthCondition.value;

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: (question.options ?? []).length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final opt = question.options![index];
            final isOther = opt.toLowerCase() == "other";

            final isSelected = isOther
                ? !question.options!.contains(selected) || selected == "Other"
                : selected == opt;

            return _SelectableCard(
              text: opt.capitalize!,
              textV3: controller.selectedHealthCondition.value,
              containerVersion: isOther ? "V3" : "V2",
              showIcon: false,
              isSelected: isSelected,
              onTap: () => controller.updateHealthCondition(opt),
              onTextChanged: (val) {
                if (isOther && val.trim().isNotEmpty) {
                  controller.updateHealthCondition(val.trim());
                }
              },
            );
          },
        );
      }),
    );
  }


  Widget _buildTrainingPreferenceScreen(OnboardingApiController controller, OnboardingQuestion question) {
    return _OnboardingPage(
      title: question.title,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: (question.options ?? []).length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.1,
        ),
        itemBuilder: (context, index) {
          final opt = question.options![index];
          final icon = _getIconForOption(opt);

          return Obx(() => _SelectableCard(
            text: opt.capitalize!,
            icon: icon,
            containerVersion: "V1",
            isSelected: controller.selectedTrainingLocation.value == opt,
            onTap: () => controller.updateTrainingLocation(opt),
          ));
        },
      ),
    );
  }

  Widget _buildTrainingLevelScreen(OnboardingApiController controller, OnboardingQuestion question) {
    return _OnboardingPage(
      title: question.title,
      child: Column(
        children: (question.options ?? []).map((opt) {
          final icon = _getIconForOption(opt);
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Obx(() => _SelectableCard(
              text: opt.capitalize!,
              subtitle: opt == "beginner"
                  ? LangKeys.justGettingStarted.tr.capitalize.toString()
                  : opt == "intermediate"
                  ? LangKeys.someFitnessExperience.tr.capitalize.toString()
                  : LangKeys.forExperiencedFitnessEnthusiasts.tr.capitalize.toString(),
              icon: icon,
              containerVersion: "V1",
              isSelected: controller.selectedTrainingLevel.value == opt,
              onTap: () => controller.updateTrainingLevel(opt),
            )),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildNutritionKnowledgeScreen(OnboardingApiController controller, OnboardingQuestion question) {
    return _OnboardingPage(
      title: question.title,
      child: Column(
        children: (question.options ?? []).map((opt) {
          final icon = _getIconForOption(opt);
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Obx(() => _SelectableCard(
              text: opt.capitalize!,
              subtitle: opt == "beginner"
                  ? LangKeys.justStartingToLearn.tr.capitalize.toString()
                  : opt == "intermediate"
                  ? LangKeys.haveSomeUnderstanding.tr.capitalize.toString()
                  : LangKeys.wellVersedInNutrition.tr.capitalize.toString(),
              icon: icon,
              containerVersion: "V1",
              isSelected: controller.selectedNutritionKnowledge.value == opt,
              onTap: () => controller.updateNutritionKnowledge(opt),
            )),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBottomNavBar(OnboardingApiController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      margin: EdgeInsets.only(bottom: MediaQuery.of(Get.context!).viewPadding.bottom),
      color: controller.currentStep.value == 0 ? Colors.transparent : AppColors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Display non-authentication error messages only
          // Obx(() => controller.errorMessage.value.isNotEmpty &&
          //     !controller.errorMessage.value.contains('401') &&
          //     !controller.errorMessage.value.contains('Unauthorized') &&
          //     !controller.errorMessage.value.contains('authentication') &&
          //     !controller.errorMessage.value.contains('Authentication')
          //     ? Container(
          //         padding: const EdgeInsets.all(12),
          //         margin: const EdgeInsets.only(bottom: 16),
          //         decoration: BoxDecoration(
          //           color: Colors.red.withOpacity(0.1),
          //           borderRadius: BorderRadius.circular(8),
          //           border: Border.all(color: Colors.red.withOpacity(0.3)),
          //         ),
          //         child: Text(
          //           controller.errorMessage.value,
          //           style: const TextStyle(color: Colors.red, fontSize: 14),
          //           textAlign: TextAlign.center,
          //         ),
          //       )
          //     : const SizedBox.shrink()),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (controller.currentStep.value > 0)
                TextButton(
                  onPressed: controller.previousStep,
                  child:  Text(LangKeys.back.tr.capitalize.toString(), style: TextStyle(color: AppColors.kLightGreyColor, fontSize: 16))
                )
              else
                SizedBox(),
                // TextButton(
                //   onPressed: () => Get.offAllNamed(AppRoutes.login),
                //   child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 16))
                // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(7, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: IndicatorMiddleware.getIndicatorColor(
                        index: index,
                        currentStep: controller.currentStep.value,
                        totalSteps: 7,
                      ),
                    ),
                  );
                }),


              ),
              FloatingActionButton(
                onPressed: controller.nextStep,
                backgroundColor: kPrimaryColor,
                elevation: 0,
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFinishButton(OnboardingApiController controller) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      margin: EdgeInsets.only(bottom: MediaQuery.of(Get.context!).viewPadding.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Display non-authentication error messages only
          // Obx(() => controller.errorMessage.value.isNotEmpty &&
          //     !controller.errorMessage.value.contains('401') &&
          //     !controller.errorMessage.value.contains('Unauthorized') &&
          //     !controller.errorMessage.value.contains('authentication') &&
          //     !controller.errorMessage.value.contains('Authentication')
          //     ? Container(
          //         padding: const EdgeInsets.all(12),
          //         margin: const EdgeInsets.only(bottom: 16),
          //         decoration: BoxDecoration(
          //           color: Colors.red.withOpacity(0.1),
          //           borderRadius: BorderRadius.circular(8),
          //           border: Border.all(color: Colors.red.withOpacity(0.3)),
          //         ),
          //         child: Text(
          //           controller.errorMessage.value,
          //           style: const TextStyle(color: Colors.red, fontSize: 14),
          //           textAlign: TextAlign.center,
          //         ),
          //       )
          //     : const SizedBox.shrink()),
          SizedBox(
            width: double.infinity,
            child: Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value ? null : controller.completeOnboarding,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: controller.isLoading.value
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                    )
                  : const Text(
                      'Finish',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
            )),
          ),
        ],
      ),
    );
  }
}

// A wrapper for standard onboarding pages
class _OnboardingPage extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;

  const _OnboardingPage({Key? key, required this.title, this.subtitle, required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(subtitle!, style: const TextStyle(fontSize: 16, color: Colors.grey)),
            ],
            const SizedBox(height: 32),
            child,
          ],
        ),
      ),
    );
  }
}

// A reusable card for selection
class _SelectableCard extends StatelessWidget {
  final String text;
  final String? textV3;
  final String? subtitle;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showIcon;
  final String containerVersion;
  final Function(String)? onTextChanged; // 🔥 callback for V3


  const _SelectableCard({
    Key? key,
    required this.text,
     this.textV3 = "",
    this.subtitle,
    this.icon,
    required this.isSelected,
    required this.onTap,
    this.showIcon = true, required this.containerVersion,
    this.onTextChanged, // 🔥 new param

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

      switch(containerVersion){
        case "V1":
          return   GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.kPrimaryLightColor : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isSelected ? kPrimaryColor : Colors.grey[300]!, width: 1.5),
                boxShadow: [
                  if (!isSelected) BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (showIcon && icon != null)
                        CircleAvatar(
                          backgroundColor: isSelected ? kPrimaryColor.withOpacity(0.15) : AppColors.kPrimaryLightColor,
                          child: Icon(icon, color: isSelected ? kPrimaryColor : kPrimaryColor.withOpacity(0.8)),
                        )
                      else
                        const SizedBox(height: 40, width: 40),

                      if (isSelected)
                        const CircleAvatar(radius: 12, backgroundColor: kPrimaryColor, child: Icon(Icons.check, color: Colors.white, size: 16))
                      else
                        CircleAvatar(radius: 12, backgroundColor: Colors.grey[300]),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(subtitle!, style: const TextStyle(fontSize: 14, color: Colors.black54), maxLines: 2, overflow: TextOverflow.ellipsis,),
                      ]
                    ],
                  ),
                ],
              ),
            ),
          );
        case "V2":
          return   GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.kPrimaryLightColor : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isSelected ? kPrimaryColor : Colors.grey[300]!, width: 1.5),
                boxShadow: [
                  if (!isSelected) BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(subtitle!, style: const TextStyle(fontSize: 14, color: Colors.black54), maxLines: 2, overflow: TextOverflow.ellipsis,),
                      ],
                      if (isSelected)
                        const CircleAvatar(radius: 12, backgroundColor: kPrimaryColor, child: Icon(Icons.check, color: Colors.white, size: 16))
                      else
                        CircleAvatar(radius: 12, backgroundColor: Colors.grey[300]),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                    ],
                  ),
                ],
              ),
            ),
          );
        case "V3":
          return GestureDetector(
            onTap: onTap, // selects "Others"
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.kPrimaryLightColor : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? kPrimaryColor : Colors.grey[300]!,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Other", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      if (isSelected)
                        const CircleAvatar(
                          radius: 12,
                          backgroundColor: kPrimaryColor,
                          child: Icon(Icons.check, color: Colors.white, size: 16),
                        )
                      else
                        CircleAvatar(radius: 12, backgroundColor: Colors.grey[300]),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    initialValue: textV3,
                    decoration:  InputDecoration(
                      labelText: LangKeys.enterCondition.tr.capitalize.toString(),
                      border: OutlineInputBorder(),
                    ),
                    onFieldSubmitted: (val) {
                      if (onTextChanged != null && val.trim().isNotEmpty) {
                        onTextChanged!(val); // now updates controller
                      }
                    },
                  ),
                ],
              ),
            ),
          );



        default:
          return SizedBox();
      }

  }
}

// Gender selector for the first screen
class _GenderSelector extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;

  const _GenderSelector({Key? key, required this.label, required this.icon, required this.isSelected, required this.onTap, this.selectedColor = kPrimaryColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? selectedColor : Colors.white.withOpacity(0.2),
              border: Border.all(color: isSelected ? selectedColor : Colors.white, width: 2),
            ),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: Colors.white, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, fontSize: 16))
        ],
      ),
    );
  }
}
class IndicatorMiddleware {
  /// Returns the correct color for each indicator
  static Color getIndicatorColor({
    required int index,
    required int currentStep,
    required int totalSteps,
  }) {
    // Shift step visually: show indicator 1 when on step 0, etc.
    int visualStep = currentStep + 1;

    // Ensure it doesn't exceed total steps
    if (visualStep > totalSteps) visualStep = totalSteps;
    if (visualStep > 1) visualStep--;

    // Highlight all up to current step visually
    return index < visualStep
        ? kPrimaryColor
        : AppColors.kLightGreyColor.withOpacity(0.5);
  }
}