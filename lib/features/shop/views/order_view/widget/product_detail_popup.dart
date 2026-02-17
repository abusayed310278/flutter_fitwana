import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fitwnata_app/core/app_colors.dart';
import '../controller/get_order_controller.dart';
import '../model/get_order_model.dart';

class ProductDetailPopup extends StatelessWidget {
  final Product product;

  const ProductDetailPopup({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final TextEditingController commentController = TextEditingController();
    RxInt rating = 0.obs;
    final orderController = Get.find<GetOrderController>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
            SizedBox(),
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.kTextColorPrimary),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                product.featuredImage ?? "",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 180,
                  color: AppColors.kLightGreyColor,
                  child: const Icon(Icons.image_not_supported,
                      color: AppColors.kTextColorSecondary, size: 50),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              product.name.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: AppColors.kTextColorPrimary,
              ),
            ),
            // Price Info
            Text(
              "MUR ${product.salePrice ?? product.price}",
              style: const TextStyle(
                color: AppColors.kPrimaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            if (product.salePrice != null)
              Text(
                "Original: MUR ${product.price}",
                style: const TextStyle(
                  color: AppColors.kTextColorSecondary,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            const SizedBox(height: 12),

            // Description
            Text(
              product.shortDescription != null && product.shortDescription!.isNotEmpty
                  ? product.shortDescription!.capitalizeFirst.toString()
                  : "No description available.",
              style: const TextStyle(
                color: AppColors.kTextColorSecondary,
                fontSize: 18,
                height: 1.5,
              ),
            ),
            product.description != null && product.description!.isNotEmpty
                ?  Text(
            product.description!,
              style: const TextStyle(
                color: AppColors.kTextColorSecondary,
                fontSize: 18,
                height: 1.5,
              ),
            ):SizedBox(),
            const SizedBox(height: 20),

            const Divider(height: 30, color: AppColors.kLightGreyColor),

            const Text(
              "Write a Review",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColors.kTextColorPrimary,
              ),
            ),
            const SizedBox(height: 12),

            // ⭐ Rating Stars
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(5, (index) {
                return IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => rating.value = index + 1,
                  icon: Icon(
                    index < rating.value
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                    size: 28,
                  ),
                );
              }),
            )),
            const SizedBox(height: 8),

            // 💬 Comment Box
            TextField(
              controller: commentController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Write your review here...",
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.kLightGreyColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.kPrimaryColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.kLightGreyColor),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Submit Review Button
             Obx(() {
               return orderController.isLoading.value==true?Center(child: CircularProgressIndicator(color: AppColors.appColor,),):

               SizedBox(
                 width: double.infinity,
                 child: ElevatedButton.icon(
                   onPressed: () async {
                     if (rating.value == 0) {
                       Get.snackbar(
                         "Oops",
                         "Please select a rating",
                         backgroundColor: AppColors.kDiscountColor,
                         colorText: Colors.white,
                       );
                       return;
                     }

                     final data = {
                       "product_id": product.id,
                       "rating": rating.value,
                       "comment": commentController.text.trim(),
                     };

                     print("🚀 REVIEW SUBMIT DATA: $data");
                     // final success =true;
                     final success = await orderController.sendReview(data);
                     if (success == true) {
                       // ✅ Show success snackbar first
                       Get.snackbar(
                         "Success 🎉",
                         "Your review has been submitted!",
                         backgroundColor: AppColors.kPrimaryColor,
                         colorText: Colors.white,
                       );

                       // ✅ Add small delay to let snackbar show briefly, then close popup
                       await Future.delayed(const Duration(milliseconds: 800));
                       if (Get.isBottomSheetOpen == true) {
                         Get.close(1); // closes the bottom sheet
                       }
                     } else {

                     }
                   },
                   icon: const Icon(Icons.rate_review),
                   label: const Text("Submit Review"),
                   style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.kPrimaryColor,
                     foregroundColor: Colors.white,
                     padding: const EdgeInsets.symmetric(vertical: 14),
                     shape: RoundedRectangleBorder(
                       borderRadius: BorderRadius.circular(12),
                     ),
                   ),
                 ),
               );

             },),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
