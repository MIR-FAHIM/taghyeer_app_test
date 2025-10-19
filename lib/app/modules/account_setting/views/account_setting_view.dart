import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/common/Color.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/account_setting_controller.dart';

/// Modernized "Merchant Profile" screen with:
/// - SliverAppBar + pull-to-refresh
/// - Clear KYC state banner with actions
/// - Definition-list style info card
/// - Consistent image upload cards (front/back trade, shop/org)
/// - Better layout (no fixed gigantic SizedBox heights)
/// - Accessible tap targets and error/empty states
class AccountSettingView extends GetView<AccountSettingController> {
  const AccountSettingView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        return RefreshIndicator(
          color: AppColors.themeAppColor,
          onRefresh: () async => controller.getAccountData(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverAppBar(
                backgroundColor: AppColors.themeAppColor,
                pinned: true,
                floating: false,
                expandedHeight: 150,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => Get.back(),
                ),
                centerTitle: true,
                title: Text('Merchant Profile'.tr),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.themeAppColor,
                          AppColors.themeAppColor.withOpacity(0.85),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16, bottom: 16),
                        child: _HeaderIdentity(controller: controller),
                      ),
                    ),
                  ),
                ),
              ),

              // KYC banner + contact
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (controller.kycStatus.value != 2)
                        _KycBanner(controller: controller),
                      if (controller.hotline.value.phone != null)
                        _ContactRow(controller: controller),
                    ],
                  ),
                ),
              ),

              // Profile info definition list
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _InfoCard(
                    items: [
                      _InfoItem(
                        icon: Icons.store,
                        label: 'Store Name',
                        value: controller.profileDataFromAPi.value.outlet_name,
                      ),
                      _InfoItem(
                        icon: Icons.confirmation_number,
                        label: 'Account ID',
                        value: Get.find<AuthService>().currentUser.value.customerCode,
                      ),
                      _InfoItem(
                        icon: Icons.perm_identity,
                        label: 'Merchant Name',
                        value: controller.profileDataFromAPi.value.customerName,
                      ),
                      _InfoItem(
                        icon: Icons.email,
                        label: 'Email',
                        value: controller.profileDataFromAPi.value.email,
                      ),
                      _InfoItem(
                        icon: Icons.credit_card,
                        label: 'NID',
                        value: controller.profileDataFromAPi.value.nid,
                      ),
                      _InfoItem(
                        icon: Icons.business,
                        label: 'Trade',
                        value: controller.profileDataFromAPi.value.tradeLicenseNum,
                      ),
                      _InfoItem(
                        icon: Icons.date_range,
                        label: 'Trade Expiry',
                        value: controller.profileDataFromAPi.value.tradeExpireDate,
                      ),
                    ],
                  ),
                ),
              ),

              // Trade front image
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _ImageUploadCard(
                    title: 'add-trade-image-front'.tr,
                    placeholderAsset: 'assets/images/nid.png',
                    networkUrl: controller.profileDataFromAPi.value.tradeFront == null
                        ? null
                        : 'https://shl.com.bd/uploads/tradeimages/${controller.profileDataFromAPi.value.tradeFront}',
                    memoryBase64: controller.profileDataFromAPi.value.tradeFront == null
                        ? controller.userData.value.trade_license
                        : null,
                    onTap: () => _showImagePicker(context, controller, 'trade_front'),
                  ),
                ),
              ),

              // Trade back toggle + image
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text('second-page-of-trd'.tr, style: theme.textTheme.bodyMedium),
                          ),
                          Switch(
                            value: controller.secondTrade.value,
                            onChanged: (v) => controller.secondTrade.value = v,
                            activeColor: AppColors.themeAppColor,
                          ),
                        ],
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: controller.secondTrade.value
                            ? _ImageUploadCard(
                          key: const ValueKey('trade_back_card'),
                          title: 'second-page-of-trd'.tr,
                          placeholderAsset: 'assets/images/nid.png',
                          networkUrl: controller.profileDataFromAPi.value.tradeBack == null
                              ? null
                              : 'https://shl.com.bd/uploads/tradeimages/${controller.profileDataFromAPi.value.tradeBack}',
                          memoryBase64: controller.profileDataFromAPi.value.tradeBack == null
                              ? controller.userData.value.trade_license2
                              : null,
                          onTap: () => _showImagePicker(context, controller, 'trade_back'),
                        )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ),
              ),

              // Organization/shop image
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: _ImageUploadCard(
                    title: 'add-shop-image'.tr,
                    placeholderAsset: 'assets/images/nid.png',
                    networkUrl: controller.profileDataFromAPi.value.orgImage == null
                        ? null
                        : 'https://shl.com.bd/uploads/userimages/${controller.profileDataFromAPi.value.orgImage}',
                    memoryBase64: controller.profileDataFromAPi.value.orgImage == null
                        ? controller.userData.value.org_image
                        : null,
                    onTap: () => _showImagePicker(context, controller, 'org_image'),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ),
        );
      }),
    );
  }
}

class _HeaderIdentity extends StatelessWidget {
  const _HeaderIdentity({required this.controller});
  final AccountSettingController controller;
  @override
  Widget build(BuildContext context) {
    final outlet = controller.profileDataFromAPi.value.outlet_name ?? '—';
    final code = Get.find<AuthService>().currentUser.value.customerCode ?? '—';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(outlet, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('ID: $code', style: const TextStyle(color: Colors.white70, fontSize: 13)),
      ],
    );
  }
}

class _KycBanner extends StatelessWidget {
  const _KycBanner({required this.controller});
  final AccountSettingController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.verified_user, color: Colors.red),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('contact-us-for-verify'.tr, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(
                  'Your KYC is not verified yet. Please contact support to verify your merchant profile.' ,
                  style: TextStyle(color: Colors.red.shade800, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.controller});
  final AccountSettingController controller;
  @override
  Widget build(BuildContext context) {
    final phone = controller.hotline.value.phone!;
    final email = controller.hotline.value.email ?? '';
    return Row(
      children: [
        Expanded(
          child: _ContactCard(
            label: phone,
            icon: Icons.call,
            color: Colors.blue,
            onTap: () async {
              final uri = Uri(scheme: 'tel', path: phone);
              await launchUrl(uri);
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ContactCard(
            label: email,
            icon: Icons.email,
            color: Colors.green,
            onTap: () async {
              final uri = Uri(scheme: 'mailto', path: email);
              await launchUrl(uri);
            },
          ),
        ),
      ],
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.label, required this.icon, required this.color, required this.onTap});
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: color.withOpacity(.1),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.items});
  final List<_InfoItem> items;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            for (final item in items) _InfoRow(item: item),
          ],
        ),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String? value;
  _InfoItem({required this.icon, required this.label, required this.value});
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.item});
  final _InfoItem item;
  @override
  Widget build(BuildContext context) {
    final value = (item.value == null || item.value!.trim().isEmpty) ? 'NO DATA' : item.value!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(item.icon, color: AppColors.primaryColor),
          const SizedBox(width: 12),
          SizedBox(width: 120, child: Text(item.label, style: const TextStyle(fontSize: 12, color: Colors.black54))),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageUploadCard extends StatelessWidget {
  const _ImageUploadCard({
    super.key,
    required this.title,
    required this.placeholderAsset,
    required this.onTap,
    this.networkUrl,
    this.memoryBase64,
  });
  final String title;
  final String placeholderAsset;
  final String? networkUrl; // if present, takes precedence
  final String? memoryBase64; // fallback when network is null
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    if (networkUrl != null) {
      imageWidget = CachedNetworkImage(
        imageUrl: networkUrl!,
        imageBuilder: (_, provider) => Container(
          height: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(image: provider, fit: BoxFit.cover),
          ),
        ),
        placeholder: (_, __) => _placeholder(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    } else if (memoryBase64 != null) {
      imageWidget = ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.memory(
          base64Decode(memoryBase64!),
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      );
    } else {
      imageWidget = _placeholder();
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                Icon(Icons.camera_alt, color: AppColors.themeAppColor),
              ],
            ),
            const SizedBox(height: 8),
            imageWidget,
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade100,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              placeholderAsset,
              color: Colors.grey,
              fit: BoxFit.contain,
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: AppColors.themeAppColor,
                radius: 18,
                child: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
              ),
            ),
          )
        ],
      ),
    );
  }
}

void _showImagePicker(BuildContext context, AccountSettingController controller, String type) {
  Get.bottomSheet(
    Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(2))),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text('Photo Library'.tr),
              onTap: () {
                controller.getImageAndroid13(ImageSource.gallery, type);
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: Text('Camera'.tr),
              onTap: () {
                controller.getImage(ImageSource.camera, type);
                Get.back();
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}
