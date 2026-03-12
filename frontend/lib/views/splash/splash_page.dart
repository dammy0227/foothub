import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/auth_controller.dart';
import '../../routes/app_routes.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _buttonAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.3, 0.8, curve: Curves.easeOut),
          ),
        );

    _buttonAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();
  }

  void _navigateToNextScreen() {
    final authController = Get.find<AuthController>();

    if (authController.isLoggedIn.value) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary.withOpacity(0.95),
              AppColors.primaryDark,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated background circles - Responsive sizes
            Positioned(
              top: -AppDimensions.responsiveValue(
                context: context,
                mobile: 100,
                tablet: 150,
                desktop: 200,
              ),
              right: -AppDimensions.responsiveValue(
                context: context,
                mobile: 100,
                tablet: 150,
                desktop: 200,
              ),
              child: Container(
                width: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 300,
                  tablet: 400,
                  desktop: 500,
                ),
                height: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 300,
                  tablet: 400,
                  desktop: 500,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              bottom: -AppDimensions.responsiveValue(
                context: context,
                mobile: 50,
                tablet: 75,
                desktop: 100,
              ),
              left: -AppDimensions.responsiveValue(
                context: context,
                mobile: 50,
                tablet: 75,
                desktop: 100,
              ),
              child: Container(
                width: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 200,
                  tablet: 250,
                  desktop: 300,
                ),
                height: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 200,
                  tablet: 250,
                  desktop: 300,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),
            Positioned(
              top: screenSize.height * 0.2,
              left: -30,
              child: Container(
                width: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 100,
                  tablet: 150,
                  desktop: 200,
                ),
                height: AppDimensions.responsiveValue(
                  context: context,
                  mobile: 100,
                  tablet: 150,
                  desktop: 200,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.03),
                ),
              ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated shoe image - Responsive size
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 220,
                          tablet: 250,
                          desktop: 280,
                        ),
                        height: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 220,
                          tablet: 250,
                          desktop: 280,
                        ),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: AppDimensions.responsiveValue(
                                context: context,
                                mobile: 30,
                                tablet: 40,
                                desktop: 50,
                              ),
                              offset: Offset(
                                0,
                                AppDimensions.responsiveValue(
                                  context: context,
                                  mobile: 10,
                                  tablet: 12,
                                  desktop: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1603787081207-362bcef7c144?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8c25lYWtlcnxlbnwwfHwwfHx8MA%3D%3D',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: AppColors.primary,
                                child: Icon(
                                  Icons.shopping_bag_rounded,
                                  size: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: 60,
                                    tablet: 70,
                                    desktop: 80,
                                  ),
                                  color: Colors.white,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                color: Colors.white.withOpacity(0.1),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    value:
                                        loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                  .cumulativeBytesLoaded /
                                              loadingProgress
                                                  .expectedTotalBytes!
                                        : null,
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 30,
                      tablet: 35,
                      desktop: 40,
                    ),
                  ),

                  // App name with animation
                  SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      children: [
                        Text(
                          'FOOTHUB',
                          style: AppTextStyles.heading1.copyWith(
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 36,
                              tablet: 42,
                              desktop: 48,
                            ),
                            color: Colors.white,
                            letterSpacing: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 6,
                              tablet: 7,
                              desktop: 8,
                            ),
                            shadows: const [
                              Shadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: AppDimensions.responsiveValue(
                            context: context,
                            mobile: 6,
                            tablet: 7,
                            desktop: 8,
                          ),
                        ),
                        Container(
                          height: 2,
                          width: AppDimensions.responsiveValue(
                            context: context,
                            mobile: 80,
                            tablet: 90,
                            desktop: 100,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.white.withOpacity(0.8),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: AppDimensions.responsiveValue(
                            context: context,
                            mobile: 12,
                            tablet: 14,
                            desktop: 16,
                          ),
                        ),
                        Text(
                          'Your Premium Shoe Store',
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: Colors.white.withOpacity(0.9),
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w300,
                            fontSize: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 14,
                              tablet: 15,
                              desktop: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 40,
                      tablet: 50,
                      desktop: 60,
                    ),
                  ),

                  // Get Started Button with animation
                  FadeTransition(
                    opacity: _buttonAnimation,
                    child: ScaleTransition(
                      scale: _buttonAnimation,
                      child: CustomButton(
                        text: 'GET STARTED',
                        onPressed: _navigateToNextScreen,
                        isFullWidth: false,
                        color: Colors.white,
                        textColor: AppColors.primary,
                        height: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 50,
                          tablet: 53,
                          desktop: 56,
                        ),
                        fontSize: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 16,
                          tablet: 17,
                          desktop: 18,
                        ),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(
                    height: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 16,
                      tablet: 18,
                      desktop: 20,
                    ),
                  ),

                  // Skip link for returning users
                  FadeTransition(
                    opacity: _buttonAnimation,
                    child: TextButton(
                      onPressed: _navigateToNextScreen,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.paddingL,
                            tablet: AppDimensions.paddingXL,
                            desktop: AppDimensions.paddingXXL,
                          ),
                          vertical: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.paddingS,
                            tablet: AppDimensions.paddingM,
                            desktop: AppDimensions.paddingL,
                          ),
                        ),
                      ),
                      child: Text(
                        'Already have an account? Sign In',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: AppDimensions.responsiveValue(
                            context: context,
                            mobile: AppDimensions.fontS,
                            tablet: AppDimensions.fontM,
                            desktop: AppDimensions.fontL,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Version text at bottom
            Positioned(
              bottom: AppDimensions.responsiveValue(
                context: context,
                mobile: 16,
                tablet: 18,
                desktop: 20,
              ),
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Version 1.0.0',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: AppDimensions.responsiveValue(
                      context: context,
                      mobile: 10,
                      tablet: 11,
                      desktop: 12,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
