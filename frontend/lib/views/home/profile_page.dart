import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/user_controller.dart';
import '../../app/controllers/auth_controller.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_textfield.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final UserController userController = Get.find<UserController>();
  final AuthController authController = Get.find<AuthController>();

  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    await userController.getProfile();
    final user = userController.profile.value;
    if (user != null) {
      fullNameController.text = user.fullName;
      emailController.text = user.email;
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    await userController.updateProfile({
      "fullName": fullNameController.text.trim(),
      "email": emailController.text.trim(),
    });
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "My Profile",
          style: AppTextStyles.heading4.copyWith(
            fontSize: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.fontXL,
              tablet: AppDimensions.fontXXL,
              desktop: 24,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh_rounded,
              size: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.iconM,
                tablet: AppDimensions.iconL,
                desktop: 28,
              ),
            ),
            onPressed: _loadUserData,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Obx(() {
        if (userController.isLoading.value &&
            userController.profile.value == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        return RefreshIndicator(
          onRefresh: _loadUserData,
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: AppDimensions.screenPadding(context),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Avatar - Responsive size
                  Container(
                    width: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 100,
                      tablet: 120,
                      desktop: 150,
                    ),
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 100,
                      tablet: 120,
                      desktop: 150,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryLight],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: AppDimensions.responsiveValue(
                            context: context,
                            mobile: 15,
                            tablet: 20,
                            desktop: 25,
                          ),
                          offset: Offset(
                            0,
                            AppDimensions.responsiveValue(
                              context: context,
                              mobile: 8,
                              tablet: 10,
                              desktop: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Obx(() {
                        final name =
                            userController.profile.value?.fullName ?? '';
                        return Text(
                          name.isNotEmpty ? name[0].toUpperCase() : 'U',
                          style: AppTextStyles.heading2.copyWith(
                            color: Colors.white,
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 40,
                              tablet: 50,
                              desktop: 60,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 24,
                      tablet: 32,
                      desktop: 40,
                    ),
                  ),

                  // Welcome text with name from AuthController
                  Obx(() {
                    final userName =
                        authController.currentUser.value?.fullName
                            .split(' ')
                            .first ??
                        'User';
                    return Column(
                      children: [
                        Text(
                          'Hello, $userName!',
                          style: AppTextStyles.heading4.copyWith(
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: AppDimensions.fontXL,
                              tablet: AppDimensions.fontXXL,
                              desktop: 24,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Manage your profile information',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.grey[600],
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: AppDimensions.fontM,
                              tablet: AppDimensions.fontL,
                              desktop: AppDimensions.fontXL,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 24,
                      tablet: 32,
                      desktop: 40,
                    ),
                  ),

                  // Full Name Field
                  CustomTextField(
                    controller: fullNameController,
                    labelText: "Full Name",
                    hintText: "Enter your full name",
                    prefixIcon: Icons.person_outline,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return "Full name is required";
                      if (value.length < 3) return "Name too short";
                      return null;
                    },
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 16,
                      tablet: 20,
                      desktop: 24,
                    ),
                  ),

                  // Email Field
                  CustomTextField(
                    controller: emailController,
                    labelText: "Email",
                    hintText: "Enter your email",
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return "Email is required";
                      if (!GetUtils.isEmail(value))
                        return "Enter a valid email";
                      return null;
                    },
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 24,
                      tablet: 32,
                      desktop: 40,
                    ),
                  ),

                  // Update Button
                  Obx(
                    () => CustomButton(
                      text: "Update Profile",
                      onPressed: userController.isLoading.value
                          ? null
                          : _updateProfile,
                      isLoading: userController.isLoading.value,
                      height: AppDimensions.responsiveValue(
                        context: context,
                        mobile: AppDimensions.buttonHeight,
                        tablet: 55,
                        desktop: 60,
                      ),
                    ),
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 16,
                      tablet: 20,
                      desktop: 24,
                    ),
                  ),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: AppDimensions.buttonHeight,
                      tablet: 55,
                      desktop: 60,
                    ),
                    child: OutlinedButton.icon(
                      onPressed: () => _showLogoutDialog(),
                      icon: Icon(
                        Icons.logout_rounded,
                        size: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 18,
                          tablet: 20,
                          desktop: 22,
                        ),
                      ),
                      label: Text(
                        "Logout",
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontL,
                            tablet: AppDimensions.fontXL,
                            desktop: AppDimensions.fontXXL,
                          ),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: BorderSide(color: Colors.red.withOpacity(0.5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusM,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  void _showLogoutDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        ),
        title: Text(
          'Logout',
          style: AppTextStyles.heading4.copyWith(
            fontSize: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.fontXL,
              tablet: AppDimensions.fontXXL,
              desktop: 24,
            ),
          ),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.fontM,
              tablet: AppDimensions.fontL,
              desktop: AppDimensions.fontXL,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontM,
                  tablet: AppDimensions.fontL,
                  desktop: AppDimensions.fontXL,
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.find<AuthController>().logout();
              Get.offAllNamed('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(
              'Logout',
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontM,
                  tablet: AppDimensions.fontL,
                  desktop: AppDimensions.fontXL,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
