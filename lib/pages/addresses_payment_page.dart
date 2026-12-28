import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/models/address_model.dart';
import 'package:library_system/models/payment_method_model.dart';
import 'package:library_system/models/saved_information_model.dart';
import 'package:library_system/widgets/default_badge.dart';
import 'package:library_system/widgets/saved_information_dialog_field.dart';

class AddressesPaymentPage extends StatefulWidget {
  const AddressesPaymentPage({super.key});

  @override
  State<AddressesPaymentPage> createState() => _AddressesPaymentPageState();
}

class _AddressesPaymentPageState extends State<AddressesPaymentPage> {
  late List<AddressModel> addresses;
  late List<PaymentMethodModel> paymentMethods;
  @override
  void initState() {
    super.initState();
    addresses = SavedInformationData.addresses;
    paymentMethods = SavedInformationData.paymentMethods;
  }

  // Refresh shared data
  void refreshData() {
    setState(() {
      addresses = SavedInformationData.addresses;
      paymentMethods = SavedInformationData.paymentMethods;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  // Set default address
  void setDefaultAddress(int id) {
    SavedInformationData.addresses = SavedInformationData.addresses.map((
      address,
    ) {
      return AddressModel(
        id: address.id,
        fullName: address.fullName,
        phone: address.phone,
        city: address.city,
        street: address.street,
        details: address.details,
        isDefault: address.id == id,
      );
    }).toList();

    refreshData();
  }

  // Set default payment method
  void setDefaultPayment(int id) {
    SavedInformationData.paymentMethods = SavedInformationData.paymentMethods
        .map((payment) {
          return PaymentMethodModel(
            id: payment.id,
            name: payment.name,
            type: payment.type,
            lastFourDigits: payment.lastFourDigits,
            isDefault: payment.id == id,
          );
        })
        .toList();

    refreshData();
  }

  // Add or edit address
  void showAddressDialog({AddressModel? address}) {
    final isEditing = address != null;

    final nameController = TextEditingController(text: address?.fullName ?? '');

    final phoneController = TextEditingController(text: address?.phone ?? '');

    final cityController = TextEditingController(text: address?.city ?? '');

    final streetController = TextEditingController(text: address?.street ?? '');

    final detailsController = TextEditingController(
      text: address?.details ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            isEditing
                ? LocalsKeys.addressEditAddress.tr()
                : LocalsKeys.addressAddAddress.tr(),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SavedInformationDialogField(
                  controller: nameController,
                  label: LocalsKeys.authFullName.tr(),
                ),
                SavedInformationDialogField(
                  controller: phoneController,
                  label: LocalsKeys.addressPhoneNumber.tr(),
                ),
                SavedInformationDialogField(
                  controller: cityController,
                  label: LocalsKeys.addressCity.tr(),
                ),
                SavedInformationDialogField(
                  controller: streetController,
                  label: LocalsKeys.addressStreet.tr(),
                ),
                SavedInformationDialogField(
                  controller: detailsController,
                  label: LocalsKeys.addressAdditionalDetails.tr(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(LocalsKeys.commonCancel.tr()),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    phoneController.text.trim().isEmpty ||
                    cityController.text.trim().isEmpty) {
                  showMessage(LocalsKeys.addressRequiredFields.tr());
                  return;
                }

                if (isEditing) {
                  SavedInformationData.addresses = SavedInformationData
                      .addresses
                      .map((item) {
                        if (item.id == address.id) {
                          return AddressModel(
                            id: item.id,
                            fullName: nameController.text.trim(),
                            phone: phoneController.text.trim(),
                            city: cityController.text.trim(),
                            street: streetController.text.trim(),
                            details: detailsController.text.trim(),
                            isDefault: item.isDefault,
                          );
                        }

                        return item;
                      })
                      .toList();
                } else {
                  final newId = SavedInformationData.addresses.isEmpty
                      ? 1
                      : SavedInformationData.addresses
                                .map((item) => item.id)
                                .reduce((a, b) => a > b ? a : b) +
                            1;

                  SavedInformationData.addresses.add(
                    AddressModel(
                      id: newId,
                      fullName: nameController.text.trim(),
                      phone: phoneController.text.trim(),
                      city: cityController.text.trim(),
                      street: streetController.text.trim(),
                      details: detailsController.text.trim(),
                      isDefault: SavedInformationData.addresses.isEmpty,
                    ),
                  );
                }

                Navigator.pop(dialogContext);
                refreshData();

                showMessage(
                  isEditing
                      ? LocalsKeys.addressUpdated.tr()
                      : LocalsKeys.addressAdded.tr(),
                );
              },
              child: Text(
                isEditing
                    ? LocalsKeys.commonSaveChanges.tr()
                    : LocalsKeys.addressAddAddress.tr(),
              ),
            ),
          ],
        );
      },
    );
  }

  // Add or edit payment method
  void showPaymentDialog({PaymentMethodModel? payment}) {
    final isEditing = payment != null;

    String selectedType = payment?.type ?? 'Cash';

    final lastFourController = TextEditingController(
      text: payment?.lastFourDigits ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                isEditing
                    ? LocalsKeys.paymentEditPaymentMethod.tr()
                    : LocalsKeys.paymentAddPaymentMethod.tr(),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioGroup<String>(
                    groupValue: selectedType,
                    onChanged: (value) {
                      setDialogState(() {
                        selectedType = value!;
                      });
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RadioListTile<String>(
                          title: Text(LocalsKeys.paymentCashOnDelivery.tr()),
                          value: 'Cash',
                        ),
                        RadioListTile<String>(
                          title: Text(LocalsKeys.paymentVisaCard.tr()),
                          value: 'Card',
                        ),
                      ],
                    ),
                  ),

                  if (selectedType == 'Card')
                    TextField(
                      controller: lastFourController,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      decoration: InputDecoration(
                        labelText: LocalsKeys.paymentLastFourDigits.tr(),
                      ),
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(LocalsKeys.commonCancel.tr()),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (selectedType == 'Card' &&
                        !RegExp(
                          r'^\d{4}$',
                        ).hasMatch(lastFourController.text.trim())) {
                      showMessage(LocalsKeys.paymentEnterFourDigits.tr());
                      return;
                    }

                    if (isEditing) {
                      SavedInformationData.paymentMethods = SavedInformationData
                          .paymentMethods
                          .map((item) {
                            if (item.id == payment.id) {
                              return PaymentMethodModel(
                                id: item.id,
                                name: selectedType == 'Cash'
                                    ? 'Cash on Delivery'
                                    : 'Visa Card',
                                type: selectedType,
                                lastFourDigits: selectedType == 'Card'
                                    ? lastFourController.text.trim()
                                    : null,
                                isDefault: item.isDefault,
                              );
                            }

                            return item;
                          })
                          .toList();
                    } else {
                      final newId = SavedInformationData.paymentMethods.isEmpty
                          ? 1
                          : SavedInformationData.paymentMethods
                                    .map((item) => item.id)
                                    .reduce((a, b) => a > b ? a : b) +
                                1;

                      SavedInformationData.paymentMethods.add(
                        PaymentMethodModel(
                          id: newId,
                          name: selectedType == 'Cash'
                              ? 'Cash on Delivery'
                              : 'Visa Card',
                          type: selectedType,
                          lastFourDigits: selectedType == 'Card'
                              ? lastFourController.text.trim()
                              : null,
                          isDefault:
                              SavedInformationData.paymentMethods.isEmpty,
                        ),
                      );
                    }

                    Navigator.pop(dialogContext);
                    refreshData();

                    showMessage(
                      isEditing
                          ? LocalsKeys.paymentMethodUpdated.tr()
                          : LocalsKeys.paymentMethodAdded.tr(),
                    );
                  },
                  child: Text(
                    isEditing
                        ? LocalsKeys.commonSaveChanges.tr()
                        : LocalsKeys.commonAdd.tr(),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Delete address
  void deleteAddress(int id) {
    final wasDefault = addresses.any((item) => item.id == id && item.isDefault);

    SavedInformationData.addresses.removeWhere((item) => item.id == id);
    if (wasDefault && SavedInformationData.addresses.isNotEmpty) {
      final first = SavedInformationData.addresses.first;

      SavedInformationData.addresses = SavedInformationData.addresses.map((
        item,
      ) {
        return AddressModel(
          id: item.id,
          fullName: item.fullName,
          phone: item.phone,
          city: item.city,
          street: item.street,
          details: item.details,
          isDefault: item.id == first.id,
        );
      }).toList();
    }

    refreshData();
    showMessage(LocalsKeys.commonDelete.tr());
  }

  // Delete payment method
  void deletePayment(int id) {
    final wasDefault = paymentMethods.any(
      (item) => item.id == id && item.isDefault,
    );

    SavedInformationData.paymentMethods.removeWhere((item) => item.id == id);

    if (wasDefault && SavedInformationData.paymentMethods.isNotEmpty) {
      final first = SavedInformationData.paymentMethods.first;

      SavedInformationData.paymentMethods = SavedInformationData.paymentMethods
          .map((item) {
            return PaymentMethodModel(
              id: item.id,
              name: item.name,
              type: item.type,
              lastFourDigits: item.lastFourDigits,
              isDefault: item.id == first.id,
            );
          })
          .toList();
    }

    refreshData();
    showMessage(LocalsKeys.commonDelete.tr());
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.background),
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.primary,
        title: Text(
          LocalsKeys.addressSavedInformation.tr(),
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
            Text(
              LocalsKeys.addressManageInformation.tr(),
              style: TextStyle(
                fontSize: AppSizes.size24,
                fontWeight: FontWeight.bold,
                color: colors.onSurface,
              ),
            ),

            const SizedBox(height: AppSizes.size8),

            Text(
              LocalsKeys.addressManageDescription.tr(),
              style: TextStyle(
                color: isDark ? AppColors.background : AppColors.grey2,
              ),
            ),

            const SizedBox(height: AppSizes.size28),

            // Saved Addresses
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalsKeys.addressSavedAddresses.tr(),
                  style: TextStyle(
                    fontSize: AppSizes.size19,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => showAddressDialog(),
                  icon: const Icon(Icons.add),
                  label: Text(LocalsKeys.commonAddNew.tr()),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.size12),

            if (addresses.isEmpty)
              Text(LocalsKeys.addressNoSavedAddresses.tr()),

            ...addresses.map(_buildAddressCard),

            const SizedBox(height: AppSizes.size28),

            // Payment Methods
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocalsKeys.paymentMethods.tr(),
                  style: TextStyle(
                    fontSize: AppSizes.size19,
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => showPaymentDialog(),
                  icon: const Icon(Icons.add),
                  label: Text(LocalsKeys.commonAddNew.tr()),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.size12),
            if (paymentMethods.isEmpty)
              Text(LocalsKeys.paymentNoSavedPaymentMethods.tr()),
            ...paymentMethods.map(_buildPaymentCard),
          ],
        ),
      ),
    );
  }

  // Address card
  Widget _buildAddressCard(AddressModel address) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.size14),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.size16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.location_on_outlined, color: colors.primary),
                const SizedBox(width: AppSizes.size8),
                Expanded(
                  child: Text(
                    address.fullName,
                    style: TextStyle(
                      color: colors.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: AppSizes.size16,
                    ),
                  ),
                ),
                if (address.isDefault) const DefaultBadge(),
              ],
            ),

            const SizedBox(height: AppSizes.size12),

            Text(
              '${address.street}, ${address.city}',
              style: TextStyle(color: colors.onSurface),
            ),

            if (address.details.isNotEmpty)
              Text(address.details, style: TextStyle(color: colors.onSurface)),

            Text(address.phone, style: TextStyle(color: colors.onSurface)),

            const SizedBox(height: AppSizes.size12),

            Row(
              children: [
                if (!address.isDefault)
                  TextButton(
                    onPressed: () => setDefaultAddress(address.id),
                    child: Text(LocalsKeys.commonSetAsDefault.tr()),
                  ),

                const Spacer(),

                IconButton(
                  onPressed: () => showAddressDialog(address: address),
                  icon: const Icon(Icons.edit_outlined),
                ),

                IconButton(
                  onPressed: () => deleteAddress(address.id),
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Payment card
  Widget _buildPaymentCard(PaymentMethodModel payment) {
    final colors = Theme.of(context).colorScheme;
    final isCash = payment.type.toLowerCase() == 'cash';

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.size14),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.size16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  isCash ? Icons.money : Icons.credit_card,
                  color: colors.primary,
                ),

                const SizedBox(width: AppSizes.size10),

                Expanded(
                  child: Text(
                    payment.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                    ),
                  ),
                ),

                if (payment.isDefault) const DefaultBadge(),
              ],
            ),

            const SizedBox(height: AppSizes.size8),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                isCash
                    ? LocalsKeys.paymentPayOnArrival.tr()
                    : '${LocalsKeys.paymentCardEnding.tr()} ${payment.lastFourDigits}',
                style: TextStyle(color: colors.onSurface),
              ),
            ),

            const SizedBox(height: AppSizes.size12),

            Row(
              children: [
                if (!payment.isDefault)
                  TextButton(
                    onPressed: () => setDefaultPayment(payment.id),
                    child: Text(LocalsKeys.commonSetAsDefault.tr()),
                  ),

                const Spacer(),
                IconButton(
                  onPressed: () => showPaymentDialog(payment: payment),
                  icon: const Icon(Icons.edit_outlined),
                ),

                IconButton(
                  onPressed: () => deletePayment(payment.id),
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
