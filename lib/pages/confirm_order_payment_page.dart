import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/saved_information_model.dart';
import 'package:library_system/pages/borrow_request_page.dart';
import 'package:library_system/pages/my_orders_archive_page.dart';
import 'package:library_system/widgets/confirm_address_form_field.dart';
import 'package:library_system/widgets/order_price_summary.dart';

import '../models/book_item_model.dart';
import '../models/address_model.dart';
import '../models/payment_method_model.dart';
import '../models/borrow_order_model.dart';

class ConfirmOrderPaymentPage extends StatefulWidget {
  final List<BookItem> books;
  final Map<int, DateTime?> returnDates;

  const ConfirmOrderPaymentPage({
    super.key,
    this.books = const [],
    this.returnDates = const {},
  });

  @override
  State<ConfirmOrderPaymentPage> createState() =>
      _ConfirmOrderPaymentPageState();
}

class _ConfirmOrderPaymentPageState extends State<ConfirmOrderPaymentPage> {
  late List<BookItem> books;
  late List<PaymentMethodModel> paymentMethods;

  int? selectedPaymentId;

  // Address Controllers
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();
  final streetController = TextEditingController();
  final detailsController = TextEditingController();

  // Card Controller
  final cardNumberController = TextEditingController();

  final addressFormKey = GlobalKey<FormState>();
  final cardFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    books = widget.books.isEmpty ? sampleBooks : widget.books;

    paymentMethods = SavedInformationData.paymentMethods;

    if (paymentMethods.isNotEmpty) {
      final defaultPayment = paymentMethods.firstWhere(
        (payment) => payment.isDefault,
        orElse: () => paymentMethods.first,
      );

      selectedPaymentId = defaultPayment.id;
    }
  }

  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    cityController.dispose();
    streetController.dispose();
    detailsController.dispose();
    cardNumberController.dispose();

    super.dispose();
  }

  int get totalPrice {
    return books.fold(0, (sum, book) => sum + book.price);
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  PaymentMethodModel? get selectedPayment {
    for (final method in paymentMethods) {
      if (method.id == selectedPaymentId) {
        return method;
      }
    }

    return null;
  }

  bool get isCardSelected {
    return selectedPayment?.type == 'Card';
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        foregroundColor: AppColors.surfaceContainer,
        title: Text(
          LocalsKeys.orderConfirmOrder.tr(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.background,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.size20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle(LocalsKeys.orderSummary.tr()),
            const SizedBox(height: AppSizes.size14),

            ...books.map((book) => buildBookItem(book)),

            const SizedBox(height: AppSizes.size24),

            sectionTitle(LocalsKeys.orderDeliveryAddress.tr()),
            const SizedBox(height: AppSizes.size14),

            buildAddressForm(),

            const SizedBox(height: AppSizes.size24),

            sectionTitle(LocalsKeys.orderPaymentMethod.tr()),
            const SizedBox(height: AppSizes.size14),

            if (paymentMethods.isEmpty)
              Text(LocalsKeys.paymentNoPaymentMethodsAvailable.tr())
            else
              RadioGroup<int>(
                groupValue: selectedPaymentId,
                onChanged: (value) {
                  setState(() {
                    selectedPaymentId = value;
                  });
                },
                child: Column(
                  children: paymentMethods.map((method) {
                    return buildPaymentCard(method);
                  }).toList(),
                ),
              ),

            if (isCardSelected) ...[
              const SizedBox(height: AppSizes.size18),
              sectionTitle(LocalsKeys.orderCardInformation.tr()),
              const SizedBox(height: AppSizes.size12),
              buildCardForm(),
            ],

            const SizedBox(height: AppSizes.size24),

            OrderPriceSummary(
              bookCountLabel: LocalsKeys.borrowNumberOfBooks.tr(),
              bookCount: '${books.length}',
              totalPriceLabel: LocalsKeys.borrowTotalPrice.tr(),
              totalPrice: '$totalPrice ${LocalsKeys.orderCurrency.tr()}',
              showDivider: true,
            ),

            const SizedBox(height: AppSizes.size25),

            SizedBox(
              width: double.infinity,
              height: AppSizes.size54,

              child: ElevatedButton(
                onPressed: confirmOrder,

                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.size12),
                  ),
                ),

                child: Text(
                  LocalsKeys.orderConfirmOrder.tr(),
                  style: TextStyle(
                    fontSize: AppSizes.size16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSizes.size20),
          ],
        ),
      ),
    );
  }

  // Section Title
  Widget sectionTitle(String title) {
    final colors = Theme.of(context).colorScheme;
    return Text(
      title,
      style: TextStyle(
        fontSize: AppSizes.size19,
        fontWeight: FontWeight.bold,
        color: colors.onSurface,
      ),
    );
  }

  // Book Item
  Widget buildBookItem(BookItem book) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final returnDate = widget.returnDates[book.id];

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.size12),

      child: Padding(
        padding: const EdgeInsets.all(AppSizes.size12),

        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.size8),

              child: Image.asset(
                book.imageUrl,
                width: AppSizes.size65,
                height: AppSizes.size85,
                fit: BoxFit.cover,

                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: AppSizes.size65,
                    height: AppSizes.size85,
                    color: AppColors.surfaceContainer,
                    child: const Icon(
                      Icons.menu_book,
                      color: AppColors.primary,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: AppSizes.size12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),

                  const SizedBox(height: AppSizes.size5),

                  Text(
                    book.author,
                    style: TextStyle(
                      fontSize: AppSizes.size13,
                      color: isDark ? AppColors.background : AppColors.grey2,
                    ),
                  ),

                  const SizedBox(height: AppSizes.size8),

                  Text(
                    returnDate == null
                        ? LocalsKeys.orderReturnNotSelected.tr()
                        : '${LocalsKeys.orderReturnDate.tr()}: ${formatDate(returnDate)}',
                    style: TextStyle(
                      fontSize: AppSizes.size12,
                      color: isDark ? AppColors.gold : AppColors.secondary,
                    ),
                  ),

                  const SizedBox(height: AppSizes.size5),
                  Text(
                    '${book.price} ${LocalsKeys.orderCurrency.tr()}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Address Form
  Widget buildAddressForm() {
    return Form(
      key: addressFormKey,

      child: Column(
        children: [
          ConfirmAddressFormField(
            controller: fullNameController,
            label: LocalsKeys.authFullName.tr(),
            icon: Icons.person_outline,
            required: true,
          ),

          ConfirmAddressFormField(
            controller: phoneController,
            label: LocalsKeys.addressPhoneNumber.tr(),
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            required: true,
          ),

          ConfirmAddressFormField(
            controller: cityController,
            label: LocalsKeys.addressCity.tr(),
            icon: Icons.location_city_outlined,
            required: true,
          ),

          ConfirmAddressFormField(
            controller: streetController,
            label: LocalsKeys.addressStreet.tr(),
            icon: Icons.signpost_outlined,
          ),

          ConfirmAddressFormField(
            controller: detailsController,
            label: LocalsKeys.addressAdditionalDetails.tr(),
            icon: Icons.home_outlined,
          ),
        ],
      ),
    );
  }

  // Payment Card
  Widget buildPaymentCard(PaymentMethodModel method) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.size12),

      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.size12),

        onTap: () {
          setState(() {
            selectedPaymentId = method.id;
           
          });
        },

        child: Padding(
          padding: const EdgeInsets.all(AppSizes.size14),

          child: Row(
            children: [
              Radio<int>(value: method.id,  activeColor: colors.primary, ),

              Icon(
                method.type == 'Cash'
                    ? Icons.payments_outlined
                    : Icons.credit_card,
   color: colors.primary,
                   size: AppSizes.size28,
              ),

              const SizedBox(width: AppSizes.size12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      method.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
 color: colors.onSurface,                      ),
                    ),

                    if (method.lastFourDigits != null)
                      Text(
'${LocalsKeys.paymentEndingIn.tr()} ${method.lastFourDigits}',                        style: TextStyle(
                          fontSize: AppSizes.size12,
  color: isDark ? AppColors.background : AppColors.grey2,                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Card Form
  Widget buildCardForm() {
     final colors = Theme.of(context).colorScheme;
      final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Form(
      key: cardFormKey,

      child: Column(
        children: [
          Text(
             LocalsKeys.paymentDemoCardInfo.tr(),
            style: TextStyle(
 color: isDark ? AppColors.background : AppColors.grey2,              fontSize: AppSizes.size12,
            ),
          ),

          const SizedBox(height: AppSizes.size12),

          TextFormField(
            controller: cardNumberController,
            keyboardType: TextInputType.number,
style: TextStyle(color: colors.onSurface), 
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],

            decoration: InputDecoration(
              labelText: LocalsKeys.paymentCardNumber.tr(),
              prefixIcon: const Icon(Icons.credit_card),
              filled: true,
              fillColor: AppColors.background,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.size12),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.size12),
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: AppSizes.size1_5,
                ),
              ),
            ),

            validator: (value) {
              if (value == null || value.trim().isEmpty) {
 return LocalsKeys.paymentEnterFourDigits.tr();              }

              return null;
            },
          ),
        ],
      ),
    );
  }

  // Confirm Order
  void confirmOrder() {
    if (books.isEmpty) {
showMessage(LocalsKeys.validationNoBooksInOrder.tr());      return;
    }

    if (!addressFormKey.currentState!.validate()) {
      return;
    }
    if (selectedPaymentId == null) {
  showMessage(LocalsKeys.validationSelectPaymentMethod.tr());       return;
    }

    final hasMissingDate = books.any(
      (book) => widget.returnDates[book.id] == null,
    );

    if (hasMissingDate) {
 showMessage(LocalsKeys.validationSelectReturnDateEveryBook.tr());      return;
    }

    if (isCardSelected && !cardFormKey.currentState!.validate()) {
      return;
    }

    final newAddress = AddressModel(
      id: DateTime.now().millisecondsSinceEpoch,
      fullName: fullNameController.text.trim(),
      phone: phoneController.text.trim(),
      city: cityController.text.trim(),
      street: streetController.text.trim(),
      details: detailsController.text.trim(),
      isDefault: false,
    );

    SavedInformationData.addresses.add(newAddress);

    final selectedPayment = paymentMethods.firstWhere(
      (method) => method.id == selectedPaymentId,
    );

    final newOrder = BorrowOrder(
      id: DateTime.now().millisecondsSinceEpoch,
      books: List<BookItem>.from(books),
      orderDate: DateTime.now(),

      returnDates: {
        for (final book in books) book.id: widget.returnDates[book.id]!,
      },

      deliveryAddress:
          '${newAddress.fullName}, '
          '${newAddress.street.isEmpty ? '' : '${newAddress.street}, '}'
          '${newAddress.city}, '
          '${newAddress.details}',

      paymentMethod: selectedPayment.name,
      totalPrice: totalPrice.toDouble(),
      status: 'Pending',
    );

    Navigator.pushReplacement(
      context,

      MaterialPageRoute(
        builder: (context) =>
            MyOrdersArchivePage(orders: [newOrder, ...sampleOrders]),
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}


