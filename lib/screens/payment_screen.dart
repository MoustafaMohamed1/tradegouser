import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../widgets/payment_method_card.dart';
import '../widgets/home/bottom_nav_bar.dart';
import 'order_review_screen.dart';

class PaymentScreen extends StatefulWidget {
  final bool isRTL;

  const PaymentScreen({super.key, required this.isRTL});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'card';

  // Card details
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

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
          widget.isRTL ? 'طرق الدفع' : 'Payment Methods',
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
                children: [
                  PaymentMethodCard(
                    method: 'card',
                    title: widget.isRTL ? 'بطاقة ائتمان' : 'Credit Card',
                    icon: Icons.credit_card,
                    isSelected: _selectedMethod == 'card',
                    onTap: () => setState(() => _selectedMethod = 'card'),
                  ),
                  const SizedBox(height: 12),

                  if (_selectedMethod == 'card')
                    Container(
                      margin: const EdgeInsets.only(top: 8, bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          TextField(
                            controller: _cardNumberController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: widget.isRTL
                                  ? 'رقم البطاقة'
                                  : 'Card Number',
                              hintText: '**** **** **** ****',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _expiryController,
                                  decoration: InputDecoration(
                                    labelText: widget.isRTL
                                        ? 'تاريخ الانتهاء'
                                        : 'Expiry Date',
                                    hintText: 'MM/YY',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: _cvvController,
                                  keyboardType: TextInputType.number,
                                  obscureText: true,
                                  decoration: InputDecoration(
                                    labelText: 'CVV',
                                    hintText: '***',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                  PaymentMethodCard(
                    method: 'apple',
                    title: 'Apple Pay',
                    icon: Icons.apple,
                    isSelected: _selectedMethod == 'apple',
                    onTap: () => setState(() => _selectedMethod = 'apple'),
                  ),
                  const SizedBox(height: 12),

                  PaymentMethodCard(
                    method: 'mada',
                    title: widget.isRTL ? 'مدى' : 'Mada',
                    icon: Icons.credit_card,
                    isSelected: _selectedMethod == 'mada',
                    onTap: () => setState(() => _selectedMethod = 'mada'),
                  ),
                  const SizedBox(height: 12),

                  PaymentMethodCard(
                    method: 'cash',
                    title: widget.isRTL
                        ? 'الدفع عند الاستلام'
                        : 'Cash on Delivery',
                    icon: Icons.money,
                    isSelected: _selectedMethod == 'cash',
                    onTap: () => setState(() => _selectedMethod = 'cash'),
                  ),
                ],
              ),
            ),
          ),

          _buildContinueButton(),
        ],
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
                builder: (context) => OrderReviewScreen(
                  isRTL: widget.isRTL,
                  paymentMethod: _selectedMethod,
                ),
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
            widget.isRTL ? 'مراجعة الطلب' : 'Review Order',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
