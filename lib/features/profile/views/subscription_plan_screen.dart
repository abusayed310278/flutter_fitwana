// subscription_plan_screen.dart

import 'package:fitwnata_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../subscription/controllers/subscription_controller.dart';
import '../../subscription/models/plan_model.dart';
import '../controllers/payment_controller.dart'; // Import payment controller

// --- CONSTANTS ---
const Color kPrimaryColor = Color(0xFF0D5D5D);
const Color kBackgroundColor = Color(0xFFF7F8F8);
const Color kTextColorPrimary = Color(0xFF1E232C);
const Color kTextColorSecondary = Color(0xFF838BA1);

class SubscriptionPlanScreen extends GetView<SubscriptionController> {
  const SubscriptionPlanScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextColorPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Choose Your Plan', style: TextStyle(color: kTextColorPrimary, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : _buildContent()),
      bottomNavigationBar: _buildContinueButton(),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Get access to premium workouts and features',
            style: TextStyle(color: kTextColorSecondary, fontSize: 16),
          ),
          const SizedBox(height: 24),
          // Show current subscription info if user has one
          if (controller.currentSubscription.value != null)
            _buildCurrentSubscriptionInfo(),
          if (controller.plans.isEmpty)
            const Center(child: Text('No subscription plans available'))
          else
            _buildPlanCards(),
          const SizedBox(height: 32),
          const Center(
            child: Text(
              'You can cancel or change your subscription\nanytime in settings.',
              textAlign: TextAlign.center,
              style: TextStyle(color: kTextColorSecondary),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildCurrentSubscriptionInfo() {
    final subscription = controller.currentSubscription.value!;
    final status = subscription['status'] as String? ?? 'unknown';
    final planName = subscription['plan']?['name'] as String? ?? 'Unknown Plan';
    final createdAt = subscription["subscription"]?["created_at"] ?? '';
    final endAt = subscription["subscription"]?["ends_at"] ?? '';
    final cancelAtPeriodEnd = subscription["subscription"]?["cancel_at_period_end"] ?? false;


    Color statusColor = Colors.grey;
    if (status == 'active') {
      statusColor = Colors.green;
    } else if (status == 'canceled') {
      statusColor = Colors.red;
    } else if (status == 'past_due') {
      statusColor = Colors.orange;
    }

    String formatDate(String dateStr) {
      try {
        final date = DateTime.parse(dateStr);
        return DateFormat('MMM dd, yyyy').format(date);
      } catch (e) {
        return dateStr;
      }
    }



    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          const Text(
            'Current Subscription',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),

          // Plan Name & Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  planName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF222222),
                  ),
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 24),

          // Subscription Details
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _detailRow('Started On:', formatDate(createdAt)),
              const SizedBox(height: 6),
              _detailRow('Ends In:', endAt.isNotEmpty ? formatDate(endAt) : 'N/A'),
              const SizedBox(height: 12),
            ],
          ),

          // Action Buttons
          if (status.toLowerCase() == 'active')
            Row(
              children: [
                // Cancel button
                ElevatedButton(
                  onPressed: () {
                    Get.defaultDialog(
                      title: 'Cancel Subscription',
                      middleText:
                      'Are you sure you want to cancel this subscription?',
                      textConfirm: 'Yes, Cancel',
                      textCancel: 'No',
                      confirmTextColor: Colors.white,
                      buttonColor: Colors.redAccent,
                      cancelTextColor: Colors.grey,
                      radius: 10,
                      onConfirm: () {
                        Get.back();
                        controller.cancelSubscription();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Cancel Subscription',
                    style:
                    TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),

                const SizedBox(width: 8),

                // Resume button if pending cancellation
                if (cancelAtPeriodEnd)
                  ElevatedButton(
                    onPressed: controller.resumeSubscription,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: statusColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Resume Subscription',
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF666666),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF333333),
            ),
          ),
        ),
      ],
    );
  }


  Widget _buildPlanCards() {
    return Column(
      children: controller.plans.map((plan) {
        return Column(
          children: [
            _PlanCard(
              tag: plan.isPopular
                  ? 'POPULAR'
                  : plan.id == 4 // Premium Annual
                      ? 'BEST VALUE'
                      : null,
              title: plan.name,
              price: plan.formattedPrice,
              period: '/${plan.interval}',
              features: plan.features,
              isSelected: controller.selectedPlan.value?.id == plan.id,
              onTap: () => controller.selectPlan(plan),
            ),
            const SizedBox(height: 16),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Obx(() => ElevatedButton(
            onPressed: controller.isLoading.value
                ? null
                : () async {
                    if (controller.selectedPlan.value == null) {
                      Get.snackbar(
                        'Error',
                        'Please select a subscription plan',
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                      return;
                    }

                    final subscription = controller.currentSubscription.value??{"status":"inactive"};
                    if(subscription["status"]=="active"){
                      // await controller.swapSubscriptionPlan();
                      await controller.subscribeToPlan();

                    }else{
                      await controller.subscribeToPlan();

                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 0,
            ),
            child: controller.isLoading.value
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                  )
                : const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          )),
    );
  }
}

// --- Custom Plan Card Widget ---

class _PlanCard extends StatelessWidget {
  final String? tag;
  final String title;
  final String price;
  final String period;
  final List<String> features;
  final bool isSelected;
  final VoidCallback onTap;

  const _PlanCard({
    this.tag,
    required this.title,
    required this.price,
    required this.period,
    required this.features,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? kPrimaryColor : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, color: kTextColorSecondary, fontWeight: FontWeight.w500)),
                    _CustomRadioButton(isSelected: isSelected),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(price, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kTextColorPrimary)),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Text(period, style: const TextStyle(fontSize: 16, color: kTextColorSecondary)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                ...features.map((feature) => _FeatureItem(text: feature)).toList(),
              ],
            ),
          ),
          if (tag != null)
            Positioned(
              top: -12,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  tag!,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CustomRadioButton extends StatelessWidget {
  final bool isSelected;
  const _CustomRadioButton({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? kPrimaryColor : Colors.grey.shade400,
          width: 2,
        ),
      ),
      child: isSelected
          ? Center(
        child: Container(
          width: 14,
          height: 14,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: kPrimaryColor,
          ),
        ),
      )
          : null,
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final String text;
  const _FeatureItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: kPrimaryColor, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15, color: kTextColorPrimary))),
        ],
      ),
    );
  }
}