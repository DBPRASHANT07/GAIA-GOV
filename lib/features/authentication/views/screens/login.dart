// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:gaia_gov/features/authentication/api/auth_service.dart';
import 'package:gaia_gov/utils/components/button/text_button.dart';
import 'package:gaia_gov/utils/routes/route_constant.dart';
import 'package:get/get.dart';
import 'package:gaia_gov/utils/components/textfields/cstm_txt_field.dart';
import 'package:gaia_gov/features/authentication/controllers/login_controller.dart';
import 'package:go_router/go_router.dart';

final authService = AuthService();

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    final mq = MediaQuery.of(context).size;

    void handleLogin(BuildContext context, LoginController controller) async {
      final email = controller.emailController.text;
      final password = controller.pwdController.text;

      if (email.isEmpty || password.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Email and Password cannot be empty"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final result = await authService.loginWithEmail(
        email: email,
        password: password,
      );

      if (result == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login successful"),
            backgroundColor: Colors.green,
          ),
        );
        context.goNamed(RouteConstants.home);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result), backgroundColor: Colors.red),
        );
      }
    }

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(mq.width * .05),
        child: Center(
          child: Container(
            height: mq.height * .55,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(mq.width * .05),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: mq.height * 0.02),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontSize: mq.width * 0.07,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: mq.height * 0.025),

                /// Email Field
                CstmTxtField(
                  keyboardType: TextInputType.emailAddress,
                  controller: controller.emailController,
                  hintText: "Email Id",
                  labelText: "Email Id",
                  prefixIcon: Icon(
                    Icons.alternate_email_rounded,
                    color: Colors.grey,
                    size: mq.width * 0.06,
                  ),
                ),

                SizedBox(height: mq.height * 0.02),

                /// Password Field
                Obx(
                  () => CstmTxtField(
                    obscureText: controller.obscureText.value,
                    controller: controller.pwdController,
                    hintText: "Password",
                    labelText: "Password",
                    prefixIcon: Icon(
                      Icons.lock_open_rounded,
                      color: Colors.grey,
                      size: mq.width * 0.06,
                    ),
                    suffixIcon: IconButton(
                      onPressed: controller.toggleObscureText,
                      icon: Icon(
                        controller.obscureText.value
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                        size: mq.width * 0.06,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: mq.height * 0.015),

                /// Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(right: mq.width * 0.01),
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.w500,
                        fontSize: mq.width * 0.035,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: mq.height * 0.035),
                ReusableButton(
                  isEnable: true,
                  borderRadius: 10.0,
                  onTap: () => handleLogin(context, controller),
                  height: mq.height * 0.06,
                  width: mq.width * .8,
                  text: 'Login',
                  textColor: Colors.white,
                ),

                SizedBox(height: mq.height * 0.04),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "New to Logistics?",
                        style: TextStyle(color: Colors.grey),
                      ),
                      SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          context.go(AppRoutes.signUp);
                        },
                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: mq.height * 0.05),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
