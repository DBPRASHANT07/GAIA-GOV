// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:gaia_gov/features/authentication/api/auth_service.dart';
import 'package:gaia_gov/features/authentication/controllers/sign_up_controller.dart';
import 'package:gaia_gov/utils/components/button/text_button.dart';
import 'package:gaia_gov/utils/components/textfields/cstm_txt_field.dart';
import 'package:gaia_gov/utils/routes/route_constant.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

final authService = AuthService();

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  void handleSignUp(BuildContext context, SignUpController controller) async {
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

    final error = await authService.signUpWithEmail(
      email: email,
      password: password,
    );

    if (error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Account created successfully"),
          backgroundColor: Colors.green,
        ),
      );
      context.go(AppRoutes.login);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpController());
    final mq = MediaQuery.of(context).size;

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
              children: [
                Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: mq.width * 0.07,
                    fontWeight: FontWeight.bold,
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

                SizedBox(height: mq.height * 0.035),

                /// Sign Up Button
                ReusableButton(
                  isEnable: true,
                  borderRadius: 10.0,
                  onTap: () => handleSignUp(context, controller),
                  height: mq.height * 0.06,
                  width: mq.width * .8,
                  text: 'Sign Up',
                  textColor: Colors.white,
                ),

                SizedBox(height: mq.height * 0.04),

                /// Already have account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        context.go(AppRoutes.login);
                      },
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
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
