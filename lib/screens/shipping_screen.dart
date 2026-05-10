import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'payment_screen.dart';

class ShippingScreen extends StatefulWidget {
  final bool isRTL;

  const ShippingScreen({super.key, required this.isRTL});

  @override
  State<ShippingScreen> createState() => _ShippingScreenState();
}

class _ShippingScreenState extends State<ShippingScreen> {
  String _selectedAddress = 'home';
  String _deliveryType = 'standard';

  final Map<String, dynamic> _addresses = {
    'home': {
      'title': 'المنزل',
      'titleEn': 'Home',
      'address': 'شارع الملك فهد، حي الملقا، الرياض',
      'addressEn': 'King Fahd Street, Al Malqa, Riyadh',
      'icon': Icons.home,
    },
    'work': {
      'title': 'العمل',
      'titleEn': 'Work',
      'address': 'برج المملكة، طريق الملك فهد، الرياض',
      'addressEn': 'Kingdom Tower, King Fahd Road, Riyadh',
      'icon': Icons.work,
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            widget.isRTL ? Icons.arrow_forward : Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isRTL ? 'تفاصيل الشحن' : 'Shipping Details',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Address Selection
                  Text(
                    widget.isRTL ? 'اختر العنوان' : 'Select Address',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._addresses.entries.map(
                    (entry) => _buildAddressCard(
                      key: entry.key,
                      title: widget.isRTL
                          ? entry.value['title']
                          : entry.value['titleEn'],
                      address: widget.isRTL
                          ? entry.value['address']
                          : entry.value['addressEn'],
                      icon: entry.value['icon'],
                      isSelected: _selectedAddress == entry.key,
                      onTap: () => setState(() => _selectedAddress = entry.key),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Delivery Options
                  Text(
                    widget.isRTL ? 'خيارات التوصيل' : 'Delivery Options',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildDeliveryOption(
                    title: widget.isRTL ? 'توصيل عادي' : 'Standard Delivery',
                    subtitle: widget.isRTL
                        ? 'يصل خلال 3-5 أيام عمل'
                        : 'Arrives in 3-5 business days',
                    price: '15',
                    isSelected: _deliveryType == 'standard',
                    onTap: () => setState(() => _deliveryType = 'standard'),
                  ),
                  const SizedBox(height: 12),
                  _buildDeliveryOption(
                    title: widget.isRTL ? 'توصيل سريع' : 'Express Delivery',
                    subtitle: widget.isRTL
                        ? 'يصل خلال 24 ساعة'
                        : 'Arrives within 24 hours',
                    price: '35',
                    isSelected: _deliveryType == 'express',
                    onTap: () => setState(() => _deliveryType = 'express'),
                  ),

                  const SizedBox(height: 24),

                  // Add New Address Button
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_location),
                    label: Text(
                      widget.isRTL ? 'إضافة عنوان جديد' : 'Add New Address',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primaryOrange,
                      side: BorderSide(color: AppColors.primaryOrange),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Continue Button
          _buildContinueButton(),
        ],
      ),
    );
  }

  Widget _buildAddressCard({
    required String key,
    required String title,
    required String address,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primaryOrange : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primaryOrange),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Radio(
              value: key,
              groupValue: _selectedAddress,
              onChanged: (_) => onTap(),
              activeColor: AppColors.primaryOrange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryOption({
    required String title,
    required String subtitle,
    required String price,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primaryOrange : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Text(
              '+${price} ${widget.isRTL ? 'ر.س' : 'SAR'}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryOrange,
              ),
            ),
            Radio(
              value: _deliveryType,
              groupValue: isSelected ? _deliveryType : null,
              onChanged: (_) => onTap(),
              activeColor: AppColors.primaryOrange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentScreen(isRTL: widget.isRTL),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryOrange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            widget.isRTL ? 'متابعة إلى الدفع' : 'Continue to Payment',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
