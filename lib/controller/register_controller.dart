import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:luxury_real_estate_flutter_ui_kit/configs/app_string.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:luxury_real_estate_flutter_ui_kit/routes/app_routes.dart';
import 'package:luxury_real_estate_flutter_ui_kit/model/register_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:luxury_real_estate_flutter_ui_kit/configs/share_pref.dart';


class RegisterController extends GetxController {
  // Full Name observables
  RxBool hasFullNameFocus = false.obs;
  RxBool hasFullNameInput = false.obs;
  FocusNode focusNode = FocusNode();
  TextEditingController fullNameController = TextEditingController();

  // Phone Number observables
  RxBool hasPhoneNumberFocus = false.obs;
  RxBool hasPhoneNumberInput = false.obs;
  FocusNode phoneNumberFocusNode = FocusNode();
  TextEditingController phoneNumberController = TextEditingController();

  // Email observables
  RxBool hasEmailFocus = false.obs;
  RxBool hasEmailInput = false.obs;
  FocusNode emailFocusNode = FocusNode();
  TextEditingController emailController = TextEditingController();

  // Password observables
  RxBool hasPasswordFocus = false.obs;
  RxBool hasPasswordInput = false.obs;
  RxBool isPasswordVisible = false.obs;
  FocusNode passwordFocusNode = FocusNode();
  TextEditingController passwordController = TextEditingController();

  // Confirm Password observables
  RxBool hasConfirmPasswordFocus = false.obs;
  RxBool hasConfirmPasswordInput = false.obs;
  RxBool isConfirmPasswordVisible = false.obs;
  FocusNode confirmPasswordFocusNode = FocusNode();
  TextEditingController confirmPasswordController = TextEditingController();

  // Other observables
  RxInt selectOption = 0.obs;
  RxBool isChecked = false.obs;
  RxBool isLoading = false.obs;
  RxBool passwordsMatch = false.obs;
  RxBool formValid = false.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Full Name listeners
    focusNode.addListener(() {
      hasFullNameFocus.value = focusNode.hasFocus;
    });
    fullNameController.addListener(() {
      hasFullNameInput.value = fullNameController.text.isNotEmpty;
      _updateFormValidation();
    });

    // Phone Number listeners
    phoneNumberFocusNode.addListener(() {
      hasPhoneNumberFocus.value = phoneNumberFocusNode.hasFocus;
    });
    phoneNumberController.addListener(() {
      hasPhoneNumberInput.value = phoneNumberController.text.isNotEmpty;
      _updateFormValidation();
    });

    // Email listeners
    emailFocusNode.addListener(() {
      hasEmailFocus.value = emailFocusNode.hasFocus;
    });
    emailController.addListener(() {
      hasEmailInput.value = emailController.text.isNotEmpty;
      _updateFormValidation();
    });

    // Password listeners
    passwordFocusNode.addListener(() {
      hasPasswordFocus.value = passwordFocusNode.hasFocus;
    });
    passwordController.addListener(() {
      hasPasswordInput.value = passwordController.text.isNotEmpty;
      _checkPasswordMatch();
      _updateFormValidation();
    });

    // Confirm Password listeners
    confirmPasswordFocusNode.addListener(() {
      hasConfirmPasswordFocus.value = confirmPasswordFocusNode.hasFocus;
    });
    confirmPasswordController.addListener(() {
      hasConfirmPasswordInput.value = confirmPasswordController.text.isNotEmpty;
      _checkPasswordMatch();
      _updateFormValidation();
    });
  }

  void toggleCheckbox() {
    isChecked.toggle();
    _updateFormValidation();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  void _checkPasswordMatch() {
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();
    
    if (password.isNotEmpty && confirmPassword.isNotEmpty) {
      passwordsMatch.value = password == confirmPassword;
    } else {
      passwordsMatch.value = false;
    }
  }

  void _updateFormValidation() {
    formValid.value = isFormValid;
  }

  bool get isFormValid {
    bool nameValid = fullNameController.text.trim().isNotEmpty;
    bool phoneValid = phoneNumberController.text.trim().isNotEmpty && 
                     _validatePhoneNumber(phoneNumberController.text.trim());
    bool emailValid = emailController.text.trim().isNotEmpty && 
                     _validateEmail(emailController.text.trim());
    bool passwordValid = passwordController.text.trim().length >= 6;
    bool confirmPasswordValid = confirmPasswordController.text.trim().isNotEmpty;
    bool passwordsMatchValid = passwordsMatch.value;
    bool termsValid = isChecked.value;
    
    // Debug print to see validation status
    print("=== Form Validation Debug ===");
    print("Name Valid: $nameValid (${fullNameController.text})");
    print("Phone Valid: $phoneValid (${phoneNumberController.text})");
    print("Email Valid: $emailValid (${emailController.text})");
    print("Password Valid: $passwordValid (length: ${passwordController.text.length})");
    print("Confirm Password Valid: $confirmPasswordValid (${confirmPasswordController.text})");
    print("Passwords Match: $passwordsMatchValid");
    print("Terms Checked: $termsValid");
    print("Overall Form Valid: ${nameValid && phoneValid && emailValid && passwordValid && confirmPasswordValid && passwordsMatchValid && termsValid}");
    print("=============================");
    
    return nameValid && 
           phoneValid && 
           emailValid && 
           passwordValid && 
           confirmPasswordValid && 
           passwordsMatchValid && 
           termsValid;
  }

  bool _validateEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  bool _validatePhoneNumber(String phone) {
    // Qatar phone numbers are typically 8 digits
    return RegExp(r'^[0-9]{8}$').hasMatch(phone);
  }

  Future<void> registerUser(String mobileNumber) async {
    // Validation
    if (fullNameController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your full name');
      return;
    }

    if (phoneNumberController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your mobile number');
      return;
    }

    if (!_validatePhoneNumber(phoneNumberController.text.trim())) {
      Get.snackbar('Error', 'Please enter a valid 8-digit mobile number');
      return;
    }

    if (emailController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your email address');
      return;
    }

    if (!_validateEmail(emailController.text.trim())) {
      Get.snackbar('Error', 'Please enter a valid email address');
      return;
    }

    if (passwordController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter a password');
      return;
    }

    if (passwordController.text.trim().length < 6) {
      Get.snackbar('Error', 'Password must be at least 6 characters long');
      return;
    }

    if (confirmPasswordController.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please confirm your password');
      return;
    }

    if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    if (!isChecked.value) {
      Get.snackbar('Error', 'Please agree to the Terms and Conditions');
      return;
    }

    final url = 'http://sanadqatar.com/api/realestate/api/register';
    
    try {
      isLoading.value = true;
      
      final response = await http.post(
        Uri.parse(url),
        body: {
          'name': fullNameController.text.trim(),
          'phone': '+974${phoneNumberController.text.trim()}', // Use form input with country code
          'email': emailController.text.trim(),
          'password': passwordController.text.trim(),
          'terms': isChecked.value ? '1' : '0',
        },
      );

      isLoading.value = false;

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        print("Registration Response: $data");

        // Parse the response into RegisterApiResponse model
        RegisterApiResponse registerResponse = RegisterApiResponse.fromJson(data);

        // Check if the registration is successful (status is true)
        if (registerResponse.status) {
          String token = registerResponse.token ?? '';
          
          // Store token in SharedPreferences
          await SharedPreferences.getInstance().then((prefs) {
            prefs.setString('token', token);
            print('Stored Token: $token');
          });

          // Set user type as existing user
          await UserTypeManager.setUserType('existing');

          Get.snackbar('Success', 'Registration successful!');
          
          // Navigate to the bottom bar view after successful registration
          Get.offAllNamed(AppRoutes.bottomBarView);
        } else {
          // Show the error message from the response
          Get.snackbar('Registration Failed', registerResponse.message);
        }
      } else {
        // Handle HTTP error
        print('Failed to register: ${response.body}');
        Get.snackbar('Registration Failed', 'Server error. Please try again.');
      }
    } catch (e) {
      isLoading.value = false;
      print('Registration Error: $e');
      Get.snackbar('Registration Failed', 'An error occurred. Please try again.');
    }
  }

  // Clear all form fields
  void clearForm() {
    fullNameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
    phoneNumberController.clear();
    isChecked.value = false;
    isPasswordVisible.value = false;
    isConfirmPasswordVisible.value = false;
    passwordsMatch.value = false;
    formValid.value = false;
  }

  @override
  void onClose() {
    focusNode.dispose();
    phoneNumberFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    fullNameController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}

// class RegisterController extends GetxController {
//   RxBool hasFullNameFocus = false.obs;
//   RxBool hasFullNameInput = false.obs;
//   RxBool hasPhoneNumberFocus = false.obs;
//   RxBool hasPhoneNumberInput = false.obs;
//   RxBool hasEmailFocus = false.obs;
//   RxBool hasEmailInput = false.obs;
//   FocusNode focusNode = FocusNode();
//   FocusNode phoneNumberFocusNode = FocusNode();
//   FocusNode emailFocusNode = FocusNode();
//   TextEditingController fullNameController = TextEditingController();
//   TextEditingController phoneNumberController = TextEditingController();
//   TextEditingController emailController = TextEditingController();

//   RxInt selectOption = 0.obs;
//   RxBool isChecked = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     focusNode.addListener(() {
//       hasFullNameFocus.value = focusNode.hasFocus;
//     });
//     phoneNumberFocusNode.addListener(() {
//       hasPhoneNumberFocus.value = phoneNumberFocusNode.hasFocus;
//     });
//     emailFocusNode.addListener(() {
//       hasEmailFocus.value = emailFocusNode.hasFocus;
//     });
//     fullNameController.addListener(() {
//       hasFullNameInput.value = fullNameController.text.isNotEmpty;
//     });
//     phoneNumberController.addListener(() {
//       hasPhoneNumberInput.value = phoneNumberController.text.isNotEmpty;
//     });
//     emailController.addListener(() {
//       hasEmailInput.value = emailController.text.isNotEmpty;
//     });
//   }

//   void toggleCheckbox() {
//     isChecked.toggle();
//   }

//   Future<void> registerUser( String mobileNumber) async {
//     // Check if any of the fields are empty
//     if (fullNameController.text.isEmpty || emailController.text.isEmpty || !isChecked.value) {
//       // Show a snackbar with an error message
//       Get.snackbar(
//         'Error',
//         'Please fill in all the fields',
//         snackPosition: SnackPosition.TOP,
//         borderRadius: 10,
//       );
//       return; // Exit the function if fields are not filled
//     }

//     final url = 'http://sanadqatar.com/api/register';
//     final response = await http.post(
//       Uri.parse(url),
//       body: {
//         'name': fullNameController.text,
//         'phone':  mobileNumber,
//         'email': emailController.text,
//         'terms': isChecked.value ? '1' : '0',
//       },
//     );

//     if (response.statusCode == 200) {
//       // Handle success
//       var data = json.decode(response.body);

//       // Parse the response into RegisterApiResponse model
//       RegisterApiResponse registerResponse = RegisterApiResponse.fromJson(data);

//       print('Registration successful: $registerResponse');
//       print("${(response.body)}");


//       // Check if the registration is successful (status is true)
//       if (registerResponse.status) {
//         String token = registerResponse.token ?? '';
//         await SharedPreferences.getInstance().then((prefs) {
//           prefs.setString('token', token);
//           print('Stored Token: ${registerResponse.token}');
//         });
//         // You can navigate to the next screen after successful registration
//         Get.offAllNamed(AppRoutes.bottomBarView);
//       } else {
//         // Show the error message from the response
//         Get.snackbar(
//           'Registration Failed',
//           registerResponse.message,
//           snackPosition: SnackPosition.TOP,
//           borderRadius: 10,
//         );
//       }
//     } else {
//       // Handle error
//       print('Failed to register: ${response.body}');
//       // Show error message if needed
//       Get.snackbar(
//         'Registration Failed',
//         'An error occurred while registering. Please try again.',
//         snackPosition: SnackPosition.TOP,
//         borderRadius: 10,
//       );
//     }
//   }


//   @override
//   void onClose() {
//     focusNode.dispose();
//     phoneNumberFocusNode.dispose();
//     emailFocusNode.dispose();
//     fullNameController.dispose();
//     phoneNumberController.dispose();
//     emailController.dispose();
//     super.onClose();
//   }
// }
