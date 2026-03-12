import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/controllers/cart_controller.dart';
import '../../app/controllers/order_controller.dart';
import '../../app/models/cart_model.dart';
import '../../theme/colors.dart';
import '../../theme/dimensions.dart';
import '../../theme/text_styles.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_textfield.dart';
import '../home/home_page.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final CartController cartController = Get.find<CartController>();
  final OrderController orderController = Get.find<OrderController>();
  final _formKey = GlobalKey<FormState>();

  // Create persistent controllers
  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _addressController;
  late final TextEditingController _apartmentController;
  late final TextEditingController _cityController;
  late final TextEditingController _postalCodeController;

  @override
  void initState() {
    super.initState();

    // Initialize controllers with current values
    _fullNameController = TextEditingController(
      text: orderController.checkoutForm['fullName']!.value,
    );
    _emailController = TextEditingController(
      text: orderController.checkoutForm['email']!.value,
    );
    _phoneController = TextEditingController(
      text: orderController.checkoutForm['phone']!.value,
    );
    _addressController = TextEditingController(
      text: orderController.checkoutForm['address']!.value,
    );
    _apartmentController = TextEditingController(
      text: orderController.checkoutForm['apartment']!.value,
    );
    _cityController = TextEditingController(
      text: orderController.checkoutForm['city']!.value,
    );
    _postalCodeController = TextEditingController(
      text: orderController.checkoutForm['postalCode']!.value,
    );

    // Add listeners to update controller values
    _fullNameController.addListener(() {
      orderController.checkoutForm['fullName']!.value =
          _fullNameController.text;
    });
    _emailController.addListener(() {
      orderController.checkoutForm['email']!.value = _emailController.text;
    });
    _phoneController.addListener(() {
      orderController.checkoutForm['phone']!.value = _phoneController.text;
    });
    _addressController.addListener(() {
      orderController.checkoutForm['address']!.value = _addressController.text;
    });
    _apartmentController.addListener(() {
      orderController.checkoutForm['apartment']!.value =
          _apartmentController.text;
    });
    _cityController.addListener(() {
      orderController.checkoutForm['city']!.value = _cityController.text;
    });
    _postalCodeController.addListener(() {
      orderController.checkoutForm['postalCode']!.value =
          _postalCodeController.text;
    });
  }

  @override
  void dispose() {
    // Dispose all controllers
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _apartmentController.dispose();
    _cityController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "Checkout",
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
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            size: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.iconM,
              tablet: AppDimensions.iconL,
              desktop: 28,
            ),
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (cartController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        final cart = cartController.cart.value;
        if (cart == null || cart.items.isEmpty) {
          return _buildEmptyCart(context);
        }

        return SingleChildScrollView(
          padding: AppDimensions.screenPadding(context),
          child: Column(
            children: [
              _buildProgressSteps(context),
              const SizedBox(height: AppDimensions.paddingXL),
              _buildContactInformation(context),
              const SizedBox(height: AppDimensions.paddingL),
              _buildShippingAddress(context),
              const SizedBox(height: AppDimensions.paddingL),
              _buildPaymentMethod(context),
              const SizedBox(height: AppDimensions.paddingL),
              _buildOrderSummary(context, cart),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: AppDimensions.responsiveValue(
              context: context,
              mobile: 120,
              tablet: 150,
              desktop: 180,
            ),
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: 120,
              tablet: 150,
              desktop: 180,
            ),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_cart_outlined,
              size: AppDimensions.responsiveValue(
                context: context,
                mobile: 60,
                tablet: 75,
                desktop: 90,
              ),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingXL),
          Text(
            'Your cart is empty',
            style: AppTextStyles.heading3.copyWith(
              fontSize: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.fontXL,
                tablet: AppDimensions.fontXXL,
                desktop: 24,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Text(
            'Add items to your cart before checkout',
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
          const SizedBox(height: AppDimensions.paddingXL),
          CustomButton(
            text: 'Continue Shopping',
            onPressed: () => Get.back(),
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.buttonHeight,
              tablet: 55,
              desktop: 60,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSteps(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingXL,
          tablet: AppDimensions.paddingXXL,
          desktop: 32,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildStepIndicator(context, 1, 'Shipping', true),
          Expanded(child: Container(height: 2, color: Colors.grey[300])),
          _buildStepIndicator(context, 2, 'Payment', false),
          Expanded(child: Container(height: 2, color: Colors.grey[300])),
          _buildStepIndicator(context, 3, 'Confirmation', false),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(
    BuildContext context,
    int step,
    String label,
    bool isActive,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: AppDimensions.responsiveValue(
            context: context,
            mobile: 32,
            tablet: 36,
            desktop: 40,
          ),
          height: AppDimensions.responsiveValue(
            context: context,
            mobile: 32,
            tablet: 36,
            desktop: 40,
          ),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              step.toString(),
              style: TextStyle(
                color: isActive ? Colors.white : Colors.grey[600],
                fontWeight: FontWeight.bold,
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontM,
                  tablet: AppDimensions.fontL,
                  desktop: AppDimensions.fontXL,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: isActive ? AppColors.primary : Colors.grey[600],
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            fontSize: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.fontS,
              tablet: AppDimensions.fontM,
              desktop: AppDimensions.fontL,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactInformation(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingXL,
          tablet: AppDimensions.paddingXXL,
          desktop: 32,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(
              context,
              Icons.person_outline_rounded,
              'Contact Information',
              "We'll use this to send order updates",
            ),
            SizedBox(
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingXL,
                tablet: AppDimensions.paddingXXL,
                desktop: 32,
              ),
            ),
            CustomTextField(
              controller: _fullNameController,
              labelText: 'Full Name',
              hintText: 'John Doe',
              prefixIcon: Icons.person_outline_rounded,
            ),
            SizedBox(
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingM,
                tablet: AppDimensions.paddingL,
                desktop: AppDimensions.paddingXL,
              ),
            ),
            CustomTextField(
              controller: _emailController,
              labelText: 'Email Address',
              hintText: 'john@example.com',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(
              height: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.paddingM,
                tablet: AppDimensions.paddingL,
                desktop: AppDimensions.paddingXL,
              ),
            ),
            CustomTextField(
              controller: _phoneController,
              labelText: 'Phone Number',
              hintText: '+1 (555) 123-4567',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShippingAddress(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingXL,
          tablet: AppDimensions.paddingXXL,
          desktop: 32,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            Icons.location_on_outlined,
            'Shipping Address',
            'Where should we deliver your order?',
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingXL,
              tablet: AppDimensions.paddingXXL,
              desktop: 32,
            ),
          ),
          CustomTextField(
            controller: _addressController,
            labelText: 'Street Address',
            hintText: '123 Main St',
            prefixIcon: Icons.home_outlined,
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingM,
              tablet: AppDimensions.paddingL,
              desktop: AppDimensions.paddingXL,
            ),
          ),
          CustomTextField(
            controller: _apartmentController,
            labelText: 'Apartment, Suite, etc. (Optional)',
            hintText: 'Apt 4B',
            prefixIcon: Icons.business_outlined,
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingM,
              tablet: AppDimensions.paddingL,
              desktop: AppDimensions.paddingXL,
            ),
          ),
          CustomTextField(
            controller: _cityController,
            labelText: 'City',
            hintText: 'New York',
            prefixIcon: Icons.location_city_outlined,
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingM,
              tablet: AppDimensions.paddingL,
              desktop: AppDimensions.paddingXL,
            ),
          ),
          CustomTextField(
            controller: _postalCodeController,
            labelText: 'Postal Code',
            hintText: '10001',
            prefixIcon: Icons.markunread_mailbox_outlined,
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingM,
              tablet: AppDimensions.paddingL,
              desktop: AppDimensions.paddingXL,
            ),
          ),
          Obx(
            () => DropdownButtonFormField<String>(
              value: orderController.checkoutForm['country']!.value,
              decoration: InputDecoration(
                labelText: 'Country',
                prefixIcon: const Icon(Icons.public_outlined, size: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              items: orderController.countries
                  .map(
                    (country) =>
                        DropdownMenuItem(value: country, child: Text(country)),
                  )
                  .toList(),
              onChanged: (value) =>
                  orderController.checkoutForm['country']!.value = value!,
            ),
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingM,
              tablet: AppDimensions.paddingL,
              desktop: AppDimensions.paddingXL,
            ),
          ),
          Row(
            children: [
              Obx(
                () => Checkbox(
                  value: orderController.saveAddress.value,
                  onChanged: (val) => orderController.saveAddress.value = val!,
                  activeColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXS),
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.paddingS),
              Expanded(
                child: Text(
                  'Save this address for future orders',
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
        ],
      ),
    );
  }

  Widget _buildPaymentMethod(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingXL,
          tablet: AppDimensions.paddingXXL,
          desktop: 32,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            context,
            Icons.credit_card_rounded,
            'Payment Method',
            'How would you like to pay?',
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingXL,
              tablet: AppDimensions.paddingXXL,
              desktop: 32,
            ),
          ),
          Obx(
            () => _buildPaymentOption(
              context,
              'Stripe',
              'Credit/Debit Card',
              'Pay securely with Stripe',
              Icons.credit_card_rounded,
              orderController.checkoutForm['paymentMethod']!.value,
              (val) =>
                  orderController.checkoutForm['paymentMethod']!.value = val,
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          Obx(
            () => _buildPaymentOption(
              context,
              'Cash on Delivery',
              'Cash on Delivery',
              'Pay when you receive your order',
              Icons.local_shipping_rounded,
              orderController.checkoutForm['paymentMethod']!.value,
              (val) =>
                  orderController.checkoutForm['paymentMethod']!.value = val,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(
    BuildContext context,
    String value,
    String title,
    String subtitle,
    IconData icon,
    String groupValue,
    Function(String) onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: groupValue == value ? AppColors.primary : Colors.grey[300]!,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        color: groupValue == value
            ? AppColors.primary.withOpacity(0.05)
            : Colors.white,
      ),
      child: RadioListTile<String>(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontM,
                  tablet: AppDimensions.fontL,
                  desktop: AppDimensions.fontXL,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.grey[600],
                fontSize: AppDimensions.responsiveValue(
                  context: context,
                  mobile: AppDimensions.fontS,
                  tablet: AppDimensions.fontM,
                  desktop: AppDimensions.fontL,
                ),
              ),
            ),
          ],
        ),
        secondary: Icon(
          icon,
          size: AppDimensions.responsiveValue(
            context: context,
            mobile: AppDimensions.iconM,
            tablet: AppDimensions.iconL,
            desktop: 28,
          ),
          color: Colors.grey[600],
        ),
        value: value,
        groupValue: groupValue,
        onChanged: (val) => onChanged(val!),
        activeColor: AppColors.primary,
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(
            AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingS,
              tablet: AppDimensions.paddingM,
              desktop: AppDimensions.paddingL,
            ),
          ),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          ),
          child: Icon(
            icon,
            size: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.iconM,
              tablet: AppDimensions.iconL,
              desktop: 28,
            ),
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: AppDimensions.paddingM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.heading4.copyWith(
                  fontSize: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.fontL,
                    tablet: AppDimensions.fontXL,
                    desktop: AppDimensions.fontXXL,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(
                  color: Colors.grey[600],
                  fontSize: AppDimensions.responsiveValue(
                    context: context,
                    mobile: AppDimensions.fontS,
                    tablet: AppDimensions.fontM,
                    desktop: AppDimensions.fontL,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartModel cart) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingXL,
          tablet: AppDimensions.paddingXXL,
          desktop: 32,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Summary',
            style: AppTextStyles.heading4.copyWith(
              fontSize: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.fontXL,
                tablet: AppDimensions.fontXXL,
                desktop: 24,
              ),
            ),
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingL,
              tablet: AppDimensions.paddingXL,
              desktop: AppDimensions.paddingXXL,
            ),
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: 100,
              tablet: 120,
              desktop: 150,
            ),
            child: ListView.separated(
              itemCount: cart.items.length,
              separatorBuilder: (_, _) => const Divider(),
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return Row(
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusS,
                          ),
                          child: Container(
                            width: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 50,
                              tablet: 60,
                              desktop: 70,
                            ),
                            height: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 50,
                              tablet: 60,
                              desktop: 70,
                            ),
                            color: Colors.grey[100],
                            child: orderController.buildProductImage(
                              item,
                              size: 50,
                            ),
                          ),
                        ),
                        Positioned(
                          top: -4,
                          right: -4,
                          child: Container(
                            width: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 18,
                              tablet: 20,
                              desktop: 22,
                            ),
                            height: AppDimensions.responsiveValue(
                              context: context,
                              mobile: 18,
                              tablet: 20,
                              desktop: 22,
                            ),
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                item.quantity.toString(),
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: AppDimensions.responsiveValue(
                                    context: context,
                                    mobile: 10,
                                    tablet: 11,
                                    desktop: 12,
                                  ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: AppDimensions.paddingM),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.product.name,
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: AppDimensions.responsiveValue(
                                context: context,
                                mobile: 13,
                                tablet: 14,
                                desktop: 15,
                              ),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Wrap(
                            spacing: 8,
                            children: [
                              if (item.size > 0)
                                Text(
                                  'Size: ${item.size}',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontSize: AppDimensions.responsiveValue(
                                      context: context,
                                      mobile: 10,
                                      tablet: 11,
                                      desktop: 12,
                                    ),
                                  ),
                                ),
                              if (item.color.isNotEmpty)
                                Text(
                                  'Color: ${item.color}',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontSize: AppDimensions.responsiveValue(
                                      context: context,
                                      mobile: 10,
                                      tablet: 11,
                                      desktop: 12,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 13,
                          tablet: 14,
                          desktop: 15,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const Divider(height: AppDimensions.paddingXL),
          Obx(
            () => Column(
              children: [
                _buildPriceRow(
                  context,
                  'Subtotal',
                  '\$${orderController.subtotal.toStringAsFixed(2)}',
                ),
                const SizedBox(height: AppDimensions.paddingS),
                _buildPriceRow(
                  context,
                  'Shipping',
                  orderController.shippingCost == 0
                      ? 'FREE'
                      : '\$${orderController.shippingCost.toStringAsFixed(2)}',
                  valueColor: orderController.shippingCost == 0
                      ? AppColors.success
                      : null,
                ),
                const SizedBox(height: AppDimensions.paddingS),
                _buildPriceRow(
                  context,
                  'Estimated Tax',
                  '\$${orderController.tax.toStringAsFixed(2)}',
                ),
              ],
            ),
          ),
          const Divider(height: AppDimensions.paddingXL),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: AppTextStyles.heading4.copyWith(
                    fontSize: AppDimensions.responsiveValue(
                      context: context,
                      mobile: AppDimensions.fontXL,
                      tablet: AppDimensions.fontXXL,
                      desktop: 24,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${orderController.total.toStringAsFixed(2)}',
                      style: AppTextStyles.heading3.copyWith(
                        color: AppColors.primary,
                        fontSize: AppDimensions.responsiveValue(
                          context: context,
                          mobile: 22,
                          tablet: 24,
                          desktop: 26,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Including all taxes',
                      style: AppTextStyles.bodySmall.copyWith(
                        fontSize: AppDimensions.responsiveValue(
                          context: context,
                          mobile: AppDimensions.fontS,
                          tablet: AppDimensions.fontM,
                          desktop: AppDimensions.fontL,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingXL,
              tablet: AppDimensions.paddingXXL,
              desktop: 32,
            ),
          ),
          _buildSecurityGuarantees(context),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingXL,
              tablet: AppDimensions.paddingXXL,
              desktop: 32,
            ),
          ),
          Obx(
            () => CustomButton(
              text: 'Place Order',
              onPressed: orderController.isLoading.value
                  ? null
                  : _processCheckout,
              isLoading: orderController.isLoading.value,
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
              mobile: AppDimensions.paddingL,
              tablet: AppDimensions.paddingXL,
              desktop: AppDimensions.paddingXXL,
            ),
          ),
          Text(
            'By placing your order, you agree to our Terms of Service and Privacy Policy',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.fontS,
                tablet: AppDimensions.fontM,
                desktop: AppDimensions.fontL,
              ),
            ),
          ),
          SizedBox(
            height: AppDimensions.responsiveValue(
              context: context,
              mobile: AppDimensions.paddingL,
              tablet: AppDimensions.paddingXL,
              desktop: AppDimensions.paddingXXL,
            ),
          ),
          _buildHelpCard(context),
        ],
      ),
    );
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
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
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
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
  }

  Widget _buildSecurityGuarantees(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingM,
          tablet: AppDimensions.paddingL,
          desktop: AppDimensions.paddingXL,
        ),
      ),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        children: [
          _buildGuaranteeRow(
            context,
            Icons.lock_outline_rounded,
            'Secure 256-bit SSL encryption',
            AppColors.success,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          _buildGuaranteeRow(
            context,
            Icons.shield_outlined,
            '30-day money-back guarantee',
            Colors.blue,
          ),
          const SizedBox(height: AppDimensions.paddingS),
          _buildGuaranteeRow(
            context,
            Icons.local_shipping_rounded,
            'Free shipping on orders over \$100',
            AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildGuaranteeRow(
    BuildContext context,
    IconData icon,
    String text,
    Color color,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: AppDimensions.responsiveValue(
            context: context,
            mobile: 14,
            tablet: 16,
            desktop: 18,
          ),
          color: color,
        ),
        const SizedBox(width: AppDimensions.paddingS),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey[700],
              fontSize: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.fontS,
                tablet: AppDimensions.fontM,
                desktop: AppDimensions.fontL,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHelpCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(
        AppDimensions.responsiveValue(
          context: context,
          mobile: AppDimensions.paddingM,
          tablet: AppDimensions.paddingL,
          desktop: AppDimensions.paddingXL,
        ),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            Colors.blue.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      ),
      child: Column(
        children: [
          Text(
            'Need help with your order?',
            style: AppTextStyles.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.fontL,
                tablet: AppDimensions.fontXL,
                desktop: AppDimensions.fontXXL,
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.paddingS),
          _buildContactRow(
            context,
            Icons.phone_outlined,
            'Call us: 1-800-SHOP-HUB',
          ),
          const SizedBox(height: 4),
          _buildContactRow(
            context,
            Icons.email_outlined,
            'Email: support@shophub.com',
          ),
          const SizedBox(height: 4),
          _buildContactRow(
            context,
            Icons.chat_outlined,
            'Live chat available 24/7',
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: AppDimensions.responsiveValue(
            context: context,
            mobile: 12,
            tablet: 14,
            desktop: 16,
          ),
          color: AppColors.primary,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey[600],
              fontSize: AppDimensions.responsiveValue(
                context: context,
                mobile: AppDimensions.fontS,
                tablet: AppDimensions.fontM,
                desktop: AppDimensions.fontL,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _processCheckout() async {
    final success = await orderController.placeOrder();
    if (success) {
      Get.offAll(() => const HomePage(initialTab: 3));
    }
  }
}
