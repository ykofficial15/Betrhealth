import 'package:demo_project/app/routes/app_pages.dart';
import 'package:demo_project/components/common_image_view.dart';
import 'package:demo_project/components/custom_elevated_button.dart';
import 'package:demo_project/components/mini_icon.dart';
import 'package:demo_project/core/colors.dart';
import 'package:demo_project/core/image_strings.dart';
import 'package:demo_project/core/responsive_sizes.dart';
import 'package:demo_project/core/strings.dart';
import 'package:demo_project/core/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: ListView(
            padding: EdgeInsets.all(20.kh),
            children: [
              Center(
                child: CommonImageView(
                  height: 150.kh,
                  width: 150.kw,
                  fit: BoxFit.contain,
                  imagePath: ImageConstants.logo,
                ),
              ),
              Text(
                StringConstants.signInToBetrhealth,
                style: TextStyleUtil.k25genSans700(),
              ),
              Text(
                StringConstants.signInSub,
                style: TextStyleUtil.k15genSans500(
                  color: ColorUtil.shadowGrey20,
                ),
              ),
              50.kheightBox,

              _label(text: StringConstants.emailAddress),
              TextFormField(
                style: const TextStyle(color: ColorUtil.white),
                controller: controller.emailController,
                validator: controller.emailValidator,
                decoration: InputDecoration(
                  prefixIcon: MiniIcon(iconName: ImageConstants.email),
                ),
              ),

              20.kheightBox,
              _label(text: StringConstants.password),
              Obx(
                () => TextFormField(
                  style: const TextStyle(color: ColorUtil.white),
                  controller: controller.passwordController,
                  validator: controller.passwordValidator,
                  obscuringCharacter: '*',
                  obscureText: controller.passwordVisible.value ? false : true,
                  decoration: InputDecoration(
                    suffixIcon: GestureDetector(
                      onTap: controller.togglePasswordVisibility,
                      child: Icon(
                        controller.passwordVisible.value
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: ColorUtil.shadowGrey40,
                      ),
                    ),
                    prefixIcon: MiniIcon(iconName: ImageConstants.password),
                  ),
                ),
              ),

              5.kheightBox,
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  StringConstants.forgotPassword,
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: ColorUtil.primary,
                    color: ColorUtil.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              20.kheightBox,
              GradientButton(
                text: StringConstants.signIn,
                onPressed: controller.login,
                height: 50.kh,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              StringConstants.dontHaveAnAccount,
              style: TextStyleUtil.k14genSans500(color: ColorUtil.shadowGrey40),
            ),
            InkWell(
              onTap: () {
                Get.offAllNamed(Routes.SIGNUP);
              },
              child: Text(
                StringConstants.signUp,
                style: const TextStyle(
                  decoration: TextDecoration.underline,
                  decorationColor: ColorUtil.primary,
                  color: ColorUtil.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label({required String text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: TextStyleUtil.k14genSans600()),
        5.kheightBox,
      ],
    );
  }
}
