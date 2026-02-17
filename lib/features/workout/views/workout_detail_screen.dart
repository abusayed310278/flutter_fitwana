import 'dart:async';

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/core/components/custom_text_widget.dart';
import 'package:fitwnata_app/core/routes/app_pages.dart';
import 'package:fitwnata_app/features/workout/models/today_workout_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/workout_controller.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';


class WorkoutDetailScreen extends GetView<WorkoutController> {

   WorkoutDetailScreen({Key? key,}) : super(key: key);

  WorkoutExecutionController workoutExecutionController = Get.put(WorkoutExecutionController());

  @override
  Widget build(BuildContext context) {

    final args = Get.arguments as Map<String, dynamic>;
    final TodayWorkouts workout = args["workout"];
    final Exercises exercises = args["exercise"];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Details'),
        backgroundColor: AppColors.white,
      ),
      body: Obx(() {
        // Show loading indicator while checking subscription status
        if (controller.isCheckingSubscription.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // Auto-redirect to subscription screen if no active subscription
        if (!controller.hasActiveSubscription.value &&
            controller.subscriptionRequired.value) {
          // Use a small delay to ensure the UI is built before navigation
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Get.toNamed(AppRoutes.subscription);
          });
          // Show loading indicator while redirecting
          return const Center(child: CircularProgressIndicator());
        }

        // Show subscription required message if needed
        if (controller.subscriptionRequired.value) {
          return _buildSubscriptionRequiredView(controller);
        }
        return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Workout header
                YoutubeVideoPlayer(
                  youtubeUrl: exercises.videoUrl??"https://www.youtube.com/watch?v=IT94xC35u6k",
                  thumbnailUrl:  exercises.imageUrl??"",
                ),
                const SizedBox(height: 12.0),

                _buildWorkoutHeader(exercises),

                // Workout stats
                const SizedBox(height: 12.0),
                Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadiusGeometry.circular(14),
                      color: AppColors.backgroundColor2
                  ),
                  child:Padding(padding: EdgeInsetsGeometry.all(14),child: Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          appText(exercises.sets.toString()+" sets",fontSize: 18),
                          appText(exercises.reps.toString()+" reps",maxLines: 2000)
                        ],
                      ),
                      exercises.durationSeconds==null?SizedBox():    Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: CircularProgressIndicator(
                              value: workoutExecutionController.progress.value,
                              strokeWidth: 3,
                              backgroundColor: Colors.grey.shade300,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.iconColor),
                            ),
                          ),
                          Text(
                            "${(workoutExecutionController.progress.value * 100).toInt()}%",
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                    ],
                  ),),
                ),
                const SizedBox(height: 12.0),

                // Workout description
                exercises.description==null?SizedBox():Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadiusGeometry.circular(14),
                      border: Border.all(color: AppColors.kLightGreyColor,)
                  ),
                  child:Padding(padding: EdgeInsetsGeometry.all(8),child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      appText("Description",fontSize: 18),
                      appText(exercises.description.toString(),maxLines: 2000)
                    ],
                  ),),
                ),
                SizedBox(height: 12,),
                exercises.instructions==null?SizedBox():     Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadiusGeometry.circular(14),
                    border: Border.all(color: AppColors.kLightGreyColor,)
                  ),
                  child:Padding(padding: EdgeInsetsGeometry.all(8),child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      appText("Instructions",fontSize: 18),
                      appText(exercises.instructions.toString(),maxLines: 2000)
                    ],
                  ),),
                ),
                SizedBox(height: 12,),

                exercises.tips==null?SizedBox():Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadiusGeometry.circular(14),
                    color: AppColors.backgroundColor2
                  ),
                  child:Padding(padding: EdgeInsetsGeometry.all(8),child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      appText("Tips",fontSize: 18),
                      appText(exercises.tips.toString(),maxLines: 2000)
                    ],
                  ),),
                ),

                // Start workout button
                exercises.durationSeconds==null? SizedBox():SizedBox(
                  width: Get.width,
                  child: ElevatedButton(
                    onPressed: ()=>workoutExecutionController.isRunning.value ? null : workoutExecutionController.startWorkout(workout.assignmentId.toString(),exercises),

                    style: ElevatedButton.styleFrom(
                      backgroundColor:  workoutExecutionController.isRunning.value ? Colors.grey : AppColors.backgroundColor,
                      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 30),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(
                      workoutExecutionController.isRunning.value ? "Workout in Progress..." : "Start Workout",
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
      }),
    );
  }

  Widget _buildSubscriptionRequiredView(WorkoutController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock,
              size: 60,
              color: AppColors.backgroundColor,
            ),
            const SizedBox(height: 20),
            Text(
              controller.subscriptionMessage.value.isEmpty
                  ? 'Premium subscription required to access this content'
                  : controller.subscriptionMessage.value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            if (controller.currentTier.value.isNotEmpty)
              Text(
                'Current tier: ${controller.currentTier.value}',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.kLightGreyColor,
                ),
              ),
            const SizedBox(height: 10),
            if (controller.requiredTier.value.isNotEmpty)
              Text(
                'Required tier: ${controller.requiredTier.value}',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.kLightGreyColor,
                ),
              ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                controller.navigateToSubscription();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.backgroundColor,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Upgrade Subscription',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkoutHeader(Exercises exercise) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Workout title and level
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              appText(
                exercise.name.toString(),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 2.0),


              appText(exercise.muscleGroup.toString().capitalize.toString()+" • " + exercise.difficulty.toString().capitalize.toString(),fontSize: 18),
              exercise.equipment.toString()=="none"|| exercise.equipment.toString()=="null"?SizedBox():  appText(exercise.equipment.toString().capitalize.toString(),fontSize: 18),
              exercise.durationSeconds==null?SizedBox():     Row(
                children: [
                  Icon(Icons.access_time,color: AppColors.kLightGreyColor,),

                  appText(exercise.durationSeconds.toString()+" seconds"),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }
}
class YoutubeVideoPlayer extends StatelessWidget {
  final String youtubeUrl;
  final String? thumbnailUrl; // exercise image

  const YoutubeVideoPlayer({
    Key? key,
    required this.youtubeUrl,
    required this.thumbnailUrl,
  }) : super(key: key);

  /// Extract YouTube videoId from full URL

  String _extractVideoId(String url) {
    print("what is the url link${url}");
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    if (uri.queryParameters.containsKey('v')) {
      return uri.queryParameters['v']!;
    }
    if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments[0] : url;
    }
    return url;
  }

  void _openVideoPlayer(BuildContext context) {
    final videoId = _extractVideoId(youtubeUrl);

    final controller = YoutubePlayerController.fromVideoId(
      videoId: videoId,
      autoPlay: true,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        loop: false,
      ),
    );

    Get.dialog(
      barrierColor: AppColors.black.withValues(alpha: 0.9),

      Dialog(
        insetPadding: const EdgeInsets.all(16),
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: YoutubePlayer(
            controller: controller,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _openVideoPlayer(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Thumbnail Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: (thumbnailUrl != null && thumbnailUrl!.isNotEmpty)
                  ? Image.network(
                thumbnailUrl!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                // Handle broken or blank images
                // errorBuilder: (context, error, stackTrace) {
                //   return Container(
                //     width: double.infinity,
                //     height: 200,
                //     color: AppColors.kLightGreyColor,
                //     child: Image.asset("assets/images/image_not_found.png",fit: BoxFit.cover,),
                //   );
                // },
              )
                  : Container(
                width: double.infinity,
                height: 200,
                color: AppColors.appColor,
              ),
            ),

            // Play Button Overlay
            Container(
              decoration: BoxDecoration(shape: BoxShape.circle,   color: AppColors.buttonColor,),
              child: const Icon(
                Icons.play_arrow,
                color: AppColors.white,
                size: 64,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
