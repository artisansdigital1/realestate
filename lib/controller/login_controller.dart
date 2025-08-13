import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:luxury_real_estate_flutter_ui_kit/configs/share_pref.dart';
import 'dart:convert';
import 'package:luxury_real_estate_flutter_ui_kit/routes/app_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  // Email field observables
  RxBool emailHasFocus = false.obs;
  RxBool emailHasInput = false.obs;
  FocusNode emailFocusNode = FocusNode();
  TextEditingController emailController = TextEditingController();
  
  // Password field observables
  RxBool passwordHasFocus = false.obs;
  RxBool passwordHasInput = false.obs;
  FocusNode passwordFocusNode = FocusNode();
  TextEditingController passwordController = TextEditingController();
  
  // Password visibility
  RxBool isPasswordVisible = false.obs;
  
  // Loading state
  RxBool isLoading = false.obs;
  
  // Store user credentials
  var email = ''.obs;
  var password = ''.obs;

  @override
  void onInit() {
    super.onInit();
    
    // Email field listeners
    emailFocusNode.addListener(() {
      emailHasFocus.value = emailFocusNode.hasFocus;
    });
    emailController.addListener(() {
      emailHasInput.value = emailController.text.isNotEmpty;
      email.value = emailController.text;
    });
    
    // Password field listeners
    passwordFocusNode.addListener(() {
      passwordHasFocus.value = passwordFocusNode.hasFocus;
    });
    passwordController.addListener(() {
      passwordHasInput.value = passwordController.text.isNotEmpty;
      password.value = passwordController.text;
    });
  }

  @override
  void onClose() {
    emailFocusNode.dispose();
    emailController.dispose();
    passwordFocusNode.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool _validateEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  Future<void> loginUser() async {
    final String emailText = emailController.text.trim();
    final String passwordText = passwordController.text.trim();
    
    // Validation
    if (emailText.isEmpty) {
      Get.snackbar("Error", "Please enter your email address");
      return;
    }
    
    if (!_validateEmail(emailText)) {
      Get.snackbar("Error", "Please enter a valid email address");
      return;
    }
    
    if (passwordText.isEmpty) {
      Get.snackbar("Error", "Please enter your password");
      return;
    }
    
    if (passwordText.length < 6) {
      Get.snackbar("Error", "Password must be at least 6 characters long");
      return;
    }

    final Uri apiUrl = Uri.parse("http://sanadqatar.com/api/login-user");
    
    try {
      isLoading.value = true;
      
      final response = await http.post(
        apiUrl,
        body: {
          'email': emailText,
          'password': passwordText,
        },
      );

      final responseData = json.decode(response.body);
      print("Login API Response: $responseData");
      
      isLoading.value = false;

      if (response.statusCode == 200) {
        bool status = responseData['status'] ?? false;
        String message = responseData['message'] ?? 'Unknown error';

        print("Status: $status");
        print("Message: $message");

        if (status == true) {
          // Login successful
          String token = responseData['access_token'] ?? responseData['token'] ?? '';
          
          if (token.isNotEmpty) {
            // Store token in SharedPreferences
            await SharedPreferences.getInstance().then((prefs) {
              prefs.setString('token', token);
              print('Stored Token: $token');
            });
            
            // Set user type as existing user
            await UserTypeManager.setUserType('existing');
            
            Get.snackbar("Success", message);
            
            // Navigate to home/bottom bar
            Get.offAllNamed(AppRoutes.bottomBarView);
          } else {
            Get.snackbar("Error", "No authentication token received");
          }
          
        } else {
          // Handle error case when status is false
          Get.snackbar("Error", message);
        }
      } else if (response.statusCode == 401) {
        // Handle 401 Unauthorized
        Get.snackbar("Error", "Invalid email or password!");
      } else {
        // Handle other HTTP error codes
        Get.snackbar("Error", "Server error (${response.statusCode}). Please try again.");
      }
    } catch (e) {
      isLoading.value = false;
      print("Login API Error: $e");
      Get.snackbar("Error", "Failed to login. Please try again.");
    }
  }

  // Clear form fields
  void clearForm() {
    emailController.clear();
    passwordController.clear();
    email.value = '';
    password.value = '';
  }
}
// class LoginController extends GetxController {
//   RxBool hasFocus = false.obs;
//   RxBool hasInput = false.obs;
//   FocusNode focusNode = FocusNode();
//   TextEditingController mobileController = TextEditingController();
//   var phoneNumber = ''.obs;


//   @override
//   void onInit() {
//     super.onInit();
//     focusNode.addListener(() {
//       hasFocus.value = focusNode.hasFocus;
//     });
//     mobileController.addListener(() {
//       hasInput.value = mobileController.text.isNotEmpty;
//     });
//   }

//   @override
//   void onClose() {
//     focusNode.dispose();
//     mobileController.dispose();
//     super.onClose();
//   }

//   Future<void> sendMobileNumber() async {
//     final String mobileNumber = mobileController.text.trim();
//     if (mobileNumber.isEmpty) {
//       Get.snackbar("Error", "Please enter a valid mobile number");
//       return;
//     }

//     final Uri apiUrl = Uri.parse("http://sanadqatar.com/api/sent-mobile-number");
//     try {
//       final response = await http.post(
//         apiUrl,
//         body: {'phone': mobileNumber},
//       );

//       final responseData = json.decode(response.body);
//       print("API Response: $responseData");

//       if (response.statusCode == 200 && responseData['status'] == true) {

//         Get.snackbar("Success", responseData['message']);
//         phoneNumber.value = mobileNumber;
//         print("Stored Mobile Number: ${phoneNumber.value}");
//         Get.toNamed(AppRoutes.otpView);
//       } else {
//         Get.snackbar("Error", responseData['message'] ?? "Something went wrong");
//       }
//     } catch (e) {
//       print("API Error: $e");
//       Get.snackbar("Error", "Failed to send OTP. Please try again.");
//     }
//   }

// }
