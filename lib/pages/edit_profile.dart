import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/widgets/profile_edit_field.dart';

class EditProfile extends StatelessWidget {
  TextEditingController firstNameController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

  EditProfile({
    super.key,
    required this.firstNameController,

    required this.phoneController,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.only(left: AppSizes.size12.w),
          child: CircleAvatar(
            backgroundColor: isDark
                ? AppColors.darkSurface
                : AppColors.profileActionBackground,
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: colors.onSurface,
                size: AppSizes.size20.sp,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          LocalsKeys.profileEditProfile.tr(),
          style: TextStyle(
            color: colors.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: AppSizes.size18.sp,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.size16.r),
        child: Container(
          padding: EdgeInsets.all(AppSizes.size20.r),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.onPrimary,
            borderRadius: BorderRadius.circular(AppSizes.size20.r),
            border: isDark ? Border.all(color: AppColors.darkOutline) : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ProfileEditField(
                      label: LocalsKeys.authFirstName.tr(),
                      controller: firstNameController,
                    ),
                  ),
                  SizedBox(width: AppSizes.size12.w),
                ],
              ),
              SizedBox(height: AppSizes.size16.h),

              ProfileEditField(
                label: LocalsKeys.authMobileNumber.tr(),
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                counterText: '',
              ),
              SizedBox(height: AppSizes.size24.h),

              SizedBox(
                width: double.infinity,
                height: AppSizes.size50.h,
                child: ElevatedButton(
                  onPressed: () {
                    if (firstNameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            LocalsKeys.validationEnterFirstName.tr(),
                          ),
                        ),
                      );
                    } else if (phoneController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(LocalsKeys.validationEnterPhone.tr()),
                        ),
                      );
                    } else if (!phoneController.text.startsWith('09')) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(LocalsKeys.validationPhoneStart09.tr()),
                        ),
                      );
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.size12.r),
                    ),
                  ),
                  child: Text(
                    LocalsKeys.commonSaveChanges.tr(),
                    style: TextStyle(
                      color: colors.onPrimary,
                      fontSize: AppSizes.size16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
