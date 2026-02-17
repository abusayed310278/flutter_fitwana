import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/features/shop/views/order_view/controller/get_order_controller.dart';
import 'package:fitwnata_app/features/shop/views/order_view/model/get_order_model.dart';
import 'package:fitwnata_app/features/shop/views/order_view/order_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  String _formatDate(String? date) {
    if (date == null) return "-";
    try {
      final parsed = DateTime.parse(date);
      return DateFormat("dd MMM yyyy, hh:mm a").format(parsed);
    } catch (_) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetOrderController());

    return Scaffold(
      backgroundColor: AppColors.kBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.kPrimaryColor,
        title: const Text(
          "My Orders",
          style: TextStyle(color: AppColors.white),
        ),
        iconTheme: const IconThemeData(color: AppColors.white),
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.orders.isEmpty && controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.kPrimaryColor),
          );
        }

        if (controller.orders.isEmpty) {
          return const Center(
            child: Text(
              "No orders yet 📦",
              style: TextStyle(
                fontSize: 16,
                color: AppColors.kTextColorSecondary,
              ),
            ),
          );
        }

        return ListView.builder(
          controller: controller.scrollController,
          padding: const EdgeInsets.all(12),
          itemCount:
          controller.orders.length + (controller.hasMorePages.value ? 1 : 0),
          itemBuilder: (context, index) {
            if (index < controller.orders.length) {
              final order = controller.orders[index];
              return _buildOrderCard(order);
            } else {
              return const Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.kPrimaryColor),
                ),
              );
            }
          },
        );
      }),
    );
  }

  Widget _buildOrderCard(GetOrderData order) {
    return InkWell(
      onTap: () {
        Get.to(()=> OrderDetailScreen(order: order));
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 2,
        color: AppColors.white,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Order #${order.orderNumber}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppColors.kTextColorPrimary,
                    ),
                  ),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: order.status == "confirmed"
                          ? AppColors.kPrimaryColor.withOpacity(0.15)
                          : AppColors.kDiscountColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      order.status ?? "-",
                      style: TextStyle(
                        color: order.status == "confirmed"
                            ? AppColors.kPrimaryColor
                            : AppColors.kDiscountColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Text(
                "Total: MUR ${order.totalAmount}",
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.kTextColorPrimary,
                ),
              ),
              Text(
                "Date: ${_formatDate(order.createdAt)}",
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.kTextColorSecondary,
                ),
              ),
              const Divider(height: 24, color: AppColors.kLightGreyColor),

              // Products
              Column(
                children: order.items?.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.product?.featuredImage ?? "",
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 60,
                              height: 60,
                              color: AppColors.kLightGreyColor,
                              child: const Icon(Icons.image_not_supported,
                                  color: AppColors.kTextColorSecondary),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.product?.name ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: AppColors.kTextColorPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Qty: ${item.quantity} × MUR ${item.product!.salePrice==null?item.product!.price:item.product!.salePrice}",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.kTextColorSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList() ??
                    [],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
