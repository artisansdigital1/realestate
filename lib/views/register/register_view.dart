import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:luxury_real_estate_flutter_ui_kit/common/common_button.dart';
import 'package:luxury_real_estate_flutter_ui_kit/common/common_rich_text.dart';
import 'package:luxury_real_estate_flutter_ui_kit/common/common_status_bar.dart';
import 'package:luxury_real_estate_flutter_ui_kit/common/common_textfield.dart';
import 'package:luxury_real_estate_flutter_ui_kit/configs/app_color.dart';
import 'package:luxury_real_estate_flutter_ui_kit/configs/app_size.dart';
import 'package:luxury_real_estate_flutter_ui_kit/configs/app_string.dart';
import 'package:luxury_real_estate_flutter_ui_kit/configs/app_style.dart';
import 'package:luxury_real_estate_flutter_ui_kit/controller/register_controller.dart';
import 'package:luxury_real_estate_flutter_ui_kit/controller/register_country_picker_controller.dart';
import 'package:luxury_real_estate_flutter_ui_kit/gen/assets.gen.dart';
import 'package:luxury_real_estate_flutter_ui_kit/model/text_segment_model.dart';
import 'package:luxury_real_estate_flutter_ui_kit/routes/app_routes.dart';
import 'package:luxury_real_estate_flutter_ui_kit/views/register/widgets/otp_verfication_bottom_sheet.dart';
import 'package:luxury_real_estate_flutter_ui_kit/views/register/widgets/register_country_picker_bottom_sheet.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});

  RegisterController registerController = Get.put(RegisterController());
  RegisterCountryPickerController registerCountryPickerController =
      Get.put(RegisterCountryPickerController());
  String mobileNumber = Get.arguments ?? "";

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColor.whiteColor,
          body: buildRegisterFields(context, mobileNumber),
          bottomNavigationBar: buildTextButton(),
        ),
        const CommonStatusBar(),
      ],
    );
  }

  Widget buildRegisterFields(BuildContext context, String mobileNumber) {
    print("Received mobile number: $mobileNumber");
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: AppSize.appSize10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppString.register,
              style: AppStyle.heading1(color: AppColor.textColor),
            ),
            Text(
              AppString.registerString,
              style: AppStyle.heading4Regular(color: AppColor.descriptionColor),
            ).paddingOnly(top: AppSize.appSize12, bottom: AppSize.appSize36),
            
            // Full Name Field
            Obx(() => CommonTextField(
                  controller: registerController.fullNameController,
                  focusNode: registerController.focusNode,
                  hasFocus: registerController.hasFullNameFocus.value,
                  hasInput: registerController.hasFullNameInput.value,
                  hintText: AppString.fullName,
                  labelText: AppString.fullName,
                )),

            // Mobile Number Field
            Obx(() => Container(
              padding: EdgeInsets.only(
                top: registerController.hasPhoneNumberFocus.value ||
                    registerController.hasPhoneNumberInput.value
                    ? AppSize.appSize6
                    : AppSize.appSize14,
                bottom: registerController.hasPhoneNumberFocus.value ||
                    registerController.hasPhoneNumberInput.value
                    ? AppSize.appSize8
                    : AppSize.appSize14,
                left: registerController.hasPhoneNumberFocus.value
                    ? AppSize.appSize0
                    : AppSize.appSize16,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSize.appSize12),
                border: Border.all(
                  color: registerController.hasPhoneNumberFocus.value ||
                      registerController.hasPhoneNumberInput.value
                      ? AppColor.primaryColor
                      : AppColor.descriptionColor,
                  width: AppSize.appSizePoint7,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  registerController.hasPhoneNumberFocus.value ||
                      registerController.hasPhoneNumberInput.value
                      ? Text(
                    AppString.phoneNumber,
                    style: AppStyle.heading6Regular(
                        color: AppColor.primaryColor),
                  ).paddingOnly(
                    left: registerController.hasPhoneNumberInput.value
                        ? (registerController.hasPhoneNumberFocus.value
                        ? AppSize.appSize16
                        : AppSize.appSize0)
                        : AppSize.appSize16,
                    bottom: registerController.hasPhoneNumberInput.value
                        ? AppSize.appSize2
                        : AppSize.appSize2,
                  )
                      : const SizedBox.shrink(),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: registerController.hasPhoneNumberInput.value
                              ? (registerController.hasPhoneNumberFocus.value
                              ? AppSize.appSize16
                              : AppSize.appSize0)
                              : AppSize.appSize16,
                        ),
                        child: Text(
                          '+974', // Static country code for Qatar
                          style: AppStyle.heading4Regular(
                              color: AppColor.descriptionColor),
                        ),
                      ),
                      SizedBox(width: AppSize.appSize8),
                      Expanded(
                        child: SizedBox(
                          height: AppSize.appSize27,
                          width: double.infinity,
                          child: TextFormField(
                            focusNode: registerController.phoneNumberFocusNode,
                            controller: registerController.phoneNumberController,
                            cursorColor: AppColor.primaryColor,
                            keyboardType: TextInputType.phone,
                            style: AppStyle.heading4Regular(
                                color: AppColor.textColor),
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(AppSize.size10),
                            ],
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSize.appSize0,
                                vertical: AppSize.appSize0,
                              ),
                              isDense: true,
                              hintText: registerController.hasPhoneNumberFocus.value
                                  ? ''
                                  : AppString.phoneNumber,
                              hintStyle: AppStyle.heading4Regular(
                                  color: AppColor.descriptionColor),
                              border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(AppSize.appSize12),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(AppSize.appSize12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(AppSize.appSize12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )).paddingOnly(top: AppSize.appSize16),
            
            // Email Field
            Obx(() => CommonTextField(
                  controller: registerController.emailController,
                  focusNode: registerController.emailFocusNode,
                  hasFocus: registerController.hasEmailFocus.value,
                  hasInput: registerController.hasEmailInput.value,
                  hintText: AppString.emailAddress,
                  labelText: AppString.emailAddress,
                )).paddingOnly(top: AppSize.appSize16),

            // Password Field
            Obx(() => Container(
              padding: EdgeInsets.only(
                top: registerController.hasPasswordFocus.value ||
                    registerController.hasPasswordInput.value
                    ? AppSize.appSize6
                    : AppSize.appSize14,
                bottom: registerController.hasPasswordFocus.value ||
                    registerController.hasPasswordInput.value
                    ? AppSize.appSize8
                    : AppSize.appSize14,
                left: AppSize.appSize16,
                right: AppSize.appSize16,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSize.appSize12),
                border: Border.all(
                  color: registerController.hasPasswordFocus.value ||
                      registerController.hasPasswordInput.value
                      ? AppColor.primaryColor
                      : AppColor.descriptionColor,
                  width: AppSize.appSizePoint7,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  registerController.hasPasswordFocus.value ||
                      registerController.hasPasswordInput.value
                      ? Text(
                    AppString.password,
                    style: AppStyle.heading6Regular(
                        color: AppColor.primaryColor),
                  ).paddingOnly(
                    bottom: AppSize.appSize2,
                  )
                      : const SizedBox.shrink(),
                  SizedBox(
                    height: AppSize.appSize27,
                    width: double.infinity,
                    child: TextFormField(
                      focusNode: registerController.passwordFocusNode,
                      controller: registerController.passwordController,
                      cursorColor: AppColor.primaryColor,
                      obscureText: !registerController.isPasswordVisible.value,
                      style: AppStyle.heading4Regular(
                          color: AppColor.textColor),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSize.appSize0,
                          vertical: AppSize.appSize0,
                        ),
                        isDense: true,
                        hintText: registerController.hasPasswordFocus.value
                            ? ''
                            : AppString.password,
                        hintStyle: AppStyle.heading4Regular(
                            color: AppColor.descriptionColor),
                        suffixIcon: IconButton(
                          icon: Icon(
                            registerController.isPasswordVisible.value
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColor.descriptionColor,
                            size: AppSize.appSize20,
                          ),
                          onPressed: () {
                            registerController.togglePasswordVisibility();
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(AppSize.appSize12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(AppSize.appSize12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(AppSize.appSize12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )).paddingOnly(top: AppSize.appSize16),

            // Confirm Password Field
            Obx(() => Container(
              padding: EdgeInsets.only(
                top: registerController.hasConfirmPasswordFocus.value ||
                    registerController.hasConfirmPasswordInput.value
                    ? AppSize.appSize6
                    : AppSize.appSize14,
                bottom: registerController.hasConfirmPasswordFocus.value ||
                    registerController.hasConfirmPasswordInput.value
                    ? AppSize.appSize8
                    : AppSize.appSize14,
                left: AppSize.appSize16,
                right: AppSize.appSize16,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSize.appSize12),
                border: Border.all(
                  color: registerController.hasConfirmPasswordFocus.value ||
                      registerController.hasConfirmPasswordInput.value
                      ? (registerController.hasConfirmPasswordInput.value && 
                         !registerController.passwordsMatch.value &&
                         registerController.confirmPasswordController.text.isNotEmpty)
                        ? Colors.red
                        : AppColor.primaryColor
                      : AppColor.descriptionColor,
                  width: AppSize.appSizePoint7,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  registerController.hasConfirmPasswordFocus.value ||
                      registerController.hasConfirmPasswordInput.value
                      ? Text(
                    AppString.confirmPassword,
                    style: AppStyle.heading6Regular(
                        color: (registerController.hasConfirmPasswordInput.value && 
                               !registerController.passwordsMatch.value &&
                               registerController.confirmPasswordController.text.isNotEmpty)
                          ? Colors.red
                          : AppColor.primaryColor),
                  ).paddingOnly(
                    bottom: AppSize.appSize2,
                  )
                      : const SizedBox.shrink(),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: AppSize.appSize27,
                          width: double.infinity,
                          child: TextFormField(
                            focusNode: registerController.confirmPasswordFocusNode,
                            controller: registerController.confirmPasswordController,
                            cursorColor: AppColor.primaryColor,
                            obscureText: !registerController.isConfirmPasswordVisible.value,
                            style: AppStyle.heading4Regular(
                                color: AppColor.textColor),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSize.appSize0,
                                vertical: AppSize.appSize0,
                              ),
                              isDense: true,
                              hintText: registerController.hasConfirmPasswordFocus.value
                                  ? ''
                                  : AppString.confirmPassword,
                              hintStyle: AppStyle.heading4Regular(
                                  color: AppColor.descriptionColor),
                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Password match indicator
                                  if (registerController.hasConfirmPasswordInput.value && 
                                      registerController.confirmPasswordController.text.isNotEmpty)
                                    Icon(
                                      registerController.passwordsMatch.value
                                          ? Icons.check_circle
                                          : Icons.cancel,
                                      color: registerController.passwordsMatch.value
                                          ? Colors.green
                                          : Colors.red,
                                      size: AppSize.appSize20,
                                    ),
                                  // Visibility toggle
                                  IconButton(
                                    icon: Icon(
                                      registerController.isConfirmPasswordVisible.value
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: AppColor.descriptionColor,
                                      size: AppSize.appSize20,
                                    ),
                                    onPressed: () {
                                      registerController.toggleConfirmPasswordVisibility();
                                    },
                                  ),
                                ],
                              ),
                              border: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(AppSize.appSize12),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(AppSize.appSize12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(AppSize.appSize12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )).paddingOnly(top: AppSize.appSize16),

            // Password Match Status Message
            Obx(() => registerController.hasConfirmPasswordInput.value &&
                      registerController.confirmPasswordController.text.isNotEmpty
                ? Container(
                    padding: const EdgeInsets.only(
                      left: AppSize.appSize16,
                      top: AppSize.appSize8,
                    ),
                    child: Text(
                      registerController.passwordsMatch.value
                          ? "✓ Passwords match"
                          : "✗ Passwords do not match",
                      style: AppStyle.heading6Regular(
                        color: registerController.passwordsMatch.value
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                  )
                : const SizedBox.shrink()),

            // Terms and Conditions Checkbox
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    registerController.toggleCheckbox();
                  },
                  child: Obx(() => Image.asset(
                        registerController.isChecked.value
                            ? Assets.images.checkbox.path
                            : Assets.images.emptyCheckbox.path,
                        width: AppSize.appSize20,
                      )).paddingOnly(right: AppSize.appSize16),
                ),
                Expanded(
                  child: CommonRichText(
                    segments: [
                      TextSegment(
                        text: 'I agree to the ',
                        style: AppStyle.heading6Regular(color: AppColor.descriptionColor),
                      ),
                      TextSegment(
                        text: 'Terms and Conditions',
                        style: AppStyle.heading6Regular(color: AppColor.primaryColor),
                        onTap: () {
                          Get.toNamed(AppRoutes.termsconditionsView);
                        },
                      ),
                      TextSegment(
                        text: ' and ',
                        style: AppStyle.heading6Regular(color: AppColor.descriptionColor),
                      ),
                      TextSegment(
                        text: 'Privacy Policy',
                        style: AppStyle.heading6Regular(color: AppColor.primaryColor),
                        onTap: () {
                          Get.toNamed(AppRoutes.privacyPolicyView);
                        },
                      ),
                      TextSegment(
                        text: ' to be contacted via SMS, email, etc., by luxury and its partners regarding similar properties.',
                        style: AppStyle.heading6Regular(color: AppColor.descriptionColor),
                      ),
                    ],
                  ),
                ),
              ],
            ).paddingOnly(top: AppSize.appSize16),

            // Register Button
            Obx(() => CommonButton(
              onPressed: registerController.isLoading.value 
                  ? null 
                  : registerController.formValid.value
                    ? () {
                        registerController.registerUser(mobileNumber);
                      }
                    : null, // Disable button if form is not valid
              child: registerController.isLoading.value
                  ? CircularProgressIndicator(color: AppColor.whiteColor)
                  : Text(
                      AppString.continueButton,
                      style: AppStyle.heading5Medium(
                        color: registerController.formValid.value
                            ? AppColor.whiteColor
                            : AppColor.whiteColor.withOpacity(0.7),
                      ),
                    ),
            )).paddingOnly(top: AppSize.appSize36),
          ],
        ).paddingOnly(
          left: AppSize.appSize16,
          right: AppSize.appSize16,
        ),
      ),
    );
  }

  Widget buildTextButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppString.alreadyHaveAnAccount,
          style: AppStyle.heading5Regular(color: AppColor.descriptionColor),
        ),
        GestureDetector(
          onTap: () {
            Get.offNamed(AppRoutes.loginView);
          },
          child: Text(
            AppString.login,
            style: AppStyle.heading5Medium(color: AppColor.primaryColor),
          ),
        ),
      ],
    ).paddingOnly(bottom: AppSize.appSize26);
  }
}
// class RegisterView extends StatelessWidget {
//   RegisterView({super.key});

//   RegisterController registerController = Get.put(RegisterController());
//   RegisterCountryPickerController registerCountryPickerController =
//       Get.put(RegisterCountryPickerController());
//   String mobileNumber = Get.arguments ?? "";

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Scaffold(
//           backgroundColor: AppColor.whiteColor,
//           body: buildRegisterFields(context,  mobileNumber),
//           bottomNavigationBar: buildTextButton(),
//         ),
//         const CommonStatusBar(),
//       ],
//     );
//   }

//   Widget buildRegisterFields(BuildContext context,  String mobileNumber) {
//     print("Received mobile number: $mobileNumber");
//     return Center(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.only(bottom: AppSize.appSize10),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               AppString.register,
//               style: AppStyle.heading1(color: AppColor.textColor),
//             ),
//             Text(
//               AppString.registerString,
//               style: AppStyle.heading4Regular(color: AppColor.descriptionColor),
//             ).paddingOnly(top: AppSize.appSize12, bottom: AppSize.appSize36),
//             Obx(() => CommonTextField(
//                   controller: registerController.fullNameController,
//                   focusNode: registerController.focusNode,
//                   hasFocus: registerController.hasFullNameFocus.value,
//                   hasInput: registerController.hasFullNameInput.value,
//                   hintText: AppString.fullName,
//                   labelText: AppString.fullName,
//                 )),
//           /*  Obx(() => Container(
//                   padding: EdgeInsets.only(
//                     top: registerController.hasPhoneNumberFocus.value ||
//                             registerController.hasPhoneNumberInput.value
//                         ? AppSize.appSize6
//                         : AppSize.appSize14,
//                     bottom: registerController.hasPhoneNumberFocus.value ||
//                             registerController.hasPhoneNumberInput.value
//                         ? AppSize.appSize8
//                         : AppSize.appSize14,
//                     left: registerController.hasPhoneNumberFocus.value
//                         ? AppSize.appSize0
//                         : AppSize.appSize16,
//                   ),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(AppSize.appSize12),
//                     border: Border.all(
//                       color: registerController.hasPhoneNumberFocus.value ||
//                               registerController.hasPhoneNumberInput.value
//                           ? AppColor.primaryColor
//                           : AppColor.descriptionColor,
//                       width: AppSize.appSizePoint7,
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       registerController.hasPhoneNumberFocus.value ||
//                               registerController.hasPhoneNumberInput.value
//                           ? Text(
//                               AppString.phoneNumber,
//                               style: AppStyle.heading6Regular(
//                                   color: AppColor.primaryColor),
//                             ).paddingOnly(
//                               left: registerController.hasPhoneNumberInput.value
//                                   ? (registerController
//                                           .hasPhoneNumberFocus.value
//                                       ? AppSize.appSize16
//                                       : AppSize.appSize0)
//                                   : AppSize.appSize16,
//                               bottom:
//                                   registerController.hasPhoneNumberInput.value
//                                       ? AppSize.appSize2
//                                       : AppSize.appSize2,
//                             )
//                           : const SizedBox.shrink(),
//                       Row(
//                         children: [
//                           registerController.hasPhoneNumberFocus.value ||
//                                   registerController.hasPhoneNumberInput.value
//                               ? SizedBox(
//                                   // width: AppSize.appSize78,
//                                   child: IntrinsicHeight(
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         registerCountryPickerBottomSheet(
//                                             context);
//                                       },
//                                       child: Row(
//                                         children: [
//                                           Obx(() {
//                                             final selectedCountryIndex =
//                                                 registerCountryPickerController
//                                                     .selectedIndex.value;
//                                             return Text(
//                                               registerCountryPickerController
//                                                               .countries[
//                                                           selectedCountryIndex]
//                                                       [AppString.codeText] ??
//                                                   '',
//                                               style: AppStyle.heading4Regular(
//                                                   color: AppColor.primaryColor),
//                                             );
//                                           }),
//                                           Image.asset(
//                                             Assets.images.dropdown.path,
//                                             width: AppSize.appSize16,
//                                           ).paddingOnly(
//                                               left: AppSize.appSize8,
//                                               right: AppSize.appSize3),
//                                           const VerticalDivider(
//                                             color: AppColor.primaryColor,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ).paddingOnly(
//                                   left: registerController
//                                           .hasPhoneNumberInput.value
//                                       ? (registerController
//                                               .hasPhoneNumberFocus.value
//                                           ? AppSize.appSize16
//                                           : AppSize.appSize0)
//                                       : AppSize.appSize16,
//                                 )
//                               : const SizedBox.shrink(),
//                           Expanded(
//                             child: SizedBox(
//                               height: AppSize.appSize27,
//                               width: double.infinity,
//                               child: TextFormField(
//                                 focusNode:
//                                     registerController.phoneNumberFocusNode,
//                                 controller:
//                                     registerController.phoneNumberController,
//                                 cursorColor: AppColor.primaryColor,
//                                 keyboardType: TextInputType.phone,
//                                 style: AppStyle.heading4Regular(
//                                     color: AppColor.textColor),
//                                 inputFormatters: [
//                                   LengthLimitingTextInputFormatter(
//                                       AppSize.size10),
//                                 ],
//                                 decoration: InputDecoration(
//                                   contentPadding: const EdgeInsets.symmetric(
//                                     horizontal: AppSize.appSize0,
//                                     vertical: AppSize.appSize0,
//                                   ),
//                                   isDense: true,
//                                   hintText: registerController
//                                           .hasPhoneNumberFocus.value
//                                       ? ''
//                                       : AppString.phoneNumber,
//                                   hintStyle: AppStyle.heading4Regular(
//                                       color: AppColor.descriptionColor),
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(
//                                         AppSize.appSize12),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(
//                                         AppSize.appSize12),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(
//                                         AppSize.appSize12),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 )).paddingOnly(top: AppSize.appSize16),*/
//             Obx(() => CommonTextField(
//                   controller: registerController.emailController,
//                   focusNode: registerController.emailFocusNode,
//                   hasFocus: registerController.hasEmailFocus.value,
//                   hasInput: registerController.hasEmailInput.value,
//                   hintText: AppString.emailAddress,
//                   labelText: AppString.emailAddress,
//                 )).paddingOnly(top: AppSize.appSize16),
//             // Text(
//             //   AppString.areYouARealEstateAgent,
//             //   style: AppStyle.heading5Regular(color: AppColor.textColor),
//             // ).paddingOnly(top: AppSize.appSize16),
//             // Row(
//             //   children: List.generate(AppSize.size2, (index) {
//             //     return GestureDetector(
//             //       onTap: () {
//             //         registerController.updateOption(index);
//             //       },
//             //       child: Obx(() => Container(
//             //         margin: const EdgeInsets.only(right: AppSize.appSize16),
//             //         height: AppSize.appSize37,
//             //         width: AppSize.appSize75,
//             //         decoration: BoxDecoration(
//             //             borderRadius: BorderRadius.circular(AppSize.appSize12),
//             //             border: Border.all(
//             //               color: registerController.selectOption.value == index
//             //                   ? Colors.transparent
//             //                   : AppColor.descriptionColor,
//             //             ),
//             //             color: registerController.selectOption.value == index
//             //                 ? AppColor.primaryColor
//             //                 : Colors.transparent
//             //         ),
//             //         child: Center(
//             //           child: Text(
//             //             registerController.optionList[index],
//             //             style: AppStyle.heading5Regular(
//             //               color: registerController.selectOption.value == index
//             //                   ? AppColor.whiteColor
//             //                   : AppColor.descriptionColor,
//             //             ),
//             //           ),
//             //         ),
//             //       )),
//             //     );
//             //   }),
//             // ).paddingOnly(top: AppSize.appSize10),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 GestureDetector(
//                   onTap: () {
//                     registerController.toggleCheckbox();
//                   },
//                   child: Obx(() => Image.asset(
//                         registerController.isChecked.value
//                             ? Assets.images.checkbox.path
//                             : Assets.images.emptyCheckbox.path,
//                         width: AppSize.appSize20,
//                       )).paddingOnly(right: AppSize.appSize16),
//                 ),
//                 Expanded(
//                   child: CommonRichText(
//                     segments: [
//                       TextSegment(
//                         text: 'I agree to the ',
//                         style: AppStyle.heading6Regular(color: AppColor.descriptionColor),
//                       ),
//                       TextSegment(
//                         text: 'Terms and Conditions',
//                         style: AppStyle.heading6Regular(color: AppColor.primaryColor),
//                         onTap: () {
//                           Get.toNamed(AppRoutes.termsconditionsView);
//                           // Handle the Terms and Conditions click action
//                         },
//                       ),
//                       TextSegment(
//                         text: ' and ',
//                         style: AppStyle.heading6Regular(color: AppColor.descriptionColor),
//                       ),
//                       TextSegment(
//                         text: 'Privacy Policy',
//                         style: AppStyle.heading6Regular(color: AppColor.primaryColor),
//                         onTap: () {
//                           Get.toNamed(AppRoutes.privacyPolicyView);

//                           // Handle the Privacy Policy click action
//                         },
//                       ),
//                       TextSegment(
//                         text: ' to be contacted via SMS, email, etc., by luxury and its partners regarding similar properties.',
//                         style: AppStyle.heading6Regular(color: AppColor.descriptionColor),
//                       ),
//                     ],
//                   ),
//                 ),

//               ],
//             ).paddingOnly(top: AppSize.appSize16),
//             CommonButton(
//               onPressed:   () {
//                // otpVerificationBottomSheet(context);
//                registerController.registerUser( mobileNumber);

//               },
//               child: Text(
//                 AppString.continueButton,
//                 style: AppStyle.heading5Medium(color: AppColor.whiteColor),
//               ),
//             ).paddingOnly(top: AppSize.appSize36),
//           ],
//         ).paddingOnly(
//           left: AppSize.appSize16,
//           right: AppSize.appSize16,
//         ),
//       ),
//     );
//   }

//   Widget buildTextButton() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           AppString.alreadyHaveAnAccount,
//           style: AppStyle.heading5Regular(color: AppColor.descriptionColor),
//         ),
//         GestureDetector(
//           onTap: () {
//             Get.offNamed(AppRoutes.loginView);
//           },
//           child: Text(
//             AppString.login,
//             style: AppStyle.heading5Medium(color: AppColor.primaryColor),
//           ),
//         ),
//       ],
//     ).paddingOnly(bottom: AppSize.appSize26);
//   }
// }
