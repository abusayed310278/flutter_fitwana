import 'dart:convert';
import 'package:fitwnata_app/core/app_colors.dart';
import 'package:fitwnata_app/features/shop/views/order_view/controller/get_order_controller.dart';
import 'package:fitwnata_app/features/shop/views/order_view/model/get_order_model.dart';
import 'package:fitwnata_app/features/shop/views/order_view/widget/product_detail_popup.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OrderDetailScreen extends StatelessWidget {
  final GetOrderData order;

  const OrderDetailScreen({super.key, required this.order});

  String _formatDate(String? date) {
    if (date == null) return "-";
    try {
      final parsed = DateTime.parse(date);
      return DateFormat("dd MMM yyyy, hh:mm a").format(parsed);
    } catch (_) {
      return date;
    }
  }

  Map<String, dynamic>? _parseAddress(String? jsonStr) {
    if (jsonStr == null || jsonStr.isEmpty) return null;

    try {
      // Try direct JSON decode first
      return json.decode(jsonStr);
    } catch (_) {
      try {
        // If it's not valid JSON, try to convert "{street: h, city: gd}" into valid JSON
        String fixed = jsonStr
            .trim()
        // Add quotes around keys
            .replaceAllMapped(RegExp(r'(\w+)\s*:'), (m) => '"${m[1]}":')
        // Add quotes around values (if they aren’t already quoted or numeric)
            .replaceAllMapped(
            RegExp(r':\s*([^,"}]+)(?=[,}])'), (m) => ': "${m[1]!.trim()}"');

        return json.decode(fixed);
      } catch (e) {
        print("⚠️ Final JSON parse failed for address: $jsonStr");
        return null;
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    print(order.shippingAddress);
    final address = _parseAddress(order.shippingAddress);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.appColor,
        title: const Text("Order Detail", style: TextStyle(color: AppColors.white)),
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Header
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: AppColors.white,
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Order #${order.orderNumber}",
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Status: ${order.status ?? '-'}",
                          style: TextStyle(
                            color: order.status == "confirmed"
                                ? AppColors.kPrimaryColor
                                : AppColors.kDiscountColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          _formatDate(order.createdAt),
                          style: const TextStyle(
                              color: AppColors.kTextColorSecondary),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text("Total Amount: MUR ${order.totalAmount ?? 0}",
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),

                    if (address != null && address.isNotEmpty) ...[
                      const Text(
                        "Shipping Address:",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: AppColors.kTextColorPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.kLightGreyColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAddressLine("Street", address['street']),
                            _buildAddressLine("City", address['city']),
                            _buildAddressLine("Postal Code", address['postal_code']),
                            _buildAddressLine("Country", address['country']),
                          ],
                        ),
                      ),
                    ]


                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Product List
            const Text(
              "Products",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.kTextColorPrimary),
            ),
            const SizedBox(height: 8),
            ...order.items?.map((item) {
              final product = item.product;
              if (product == null) return const SizedBox.shrink();

              return Card(
                color: AppColors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          product.featuredImage ?? "",
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 70,
                            height: 70,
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
                            Text(product.name.toString(),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 14)),
                            const SizedBox(height: 4),
                            Text(
                              "Qty: ${item.quantity} × MUR ${product.salePrice ?? product.price}",
                              style:
                              const TextStyle(color: AppColors.kTextColorSecondary),
                            ),
                            const SizedBox(height: 6),
                            TextButton(
                              onPressed: () {
                                Get.bottomSheet(
                                  ProductDetailPopup(product: product),
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                );
                              },
                              style: TextButton.styleFrom(
                                  foregroundColor: AppColors.kPrimaryColor),
                              child: const Text(
                                "Show Details",
                                style: TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList() ?? [],

          ],
        ),
      ),
    );
  }

  Widget _buildAddressLine(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.kTextColorPrimary,
            ),
          ),
          Expanded(
            child: Text(
              value?.toString().isNotEmpty == true ? value.toString() : "N/A",
              style: const TextStyle(color: AppColors.kTextColorSecondary),
            ),
          ),
        ],
      ),
    );
  }

}
