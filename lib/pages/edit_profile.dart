import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_system/core/resources/app_sizes.dart';
import 'package:library_system/core/theme/app_colors.dart';
import 'package:library_system/i18n/locals_keys.dart';
import 'package:library_system/widgets/profile_edit_field.dart';

class EditProfile extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController phoneController;

  const EditProfile({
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
          padding: EdgeInsetsDirectional.only(start: AppSizes.size12.w),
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
            color: isDark ? AppColors.darkSurface : AppColors.whiteSurface,
            borderRadius: BorderRadius.circular(AppSizes.size20.r),
            border: Border.all(
              color: isDark ? AppColors.darkOutline : AppColors.cream,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileEditField(
                label: LocalsKeys.authFullName.tr(),
                controller: firstNameController,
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
                    if (firstNameController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(LocalsKeys.validationEnterName.tr()),
                        ),
                      );
                    } else if (phoneController.text.trim().isEmpty) {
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
                    } else if (phoneController.text.length < 10) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(LocalsKeys.validationPhone8Digits.tr()),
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
