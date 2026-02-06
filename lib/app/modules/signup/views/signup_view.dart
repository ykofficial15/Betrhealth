import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:demo_project/app/routes/app_pages.dart';
import 'package:demo_project/components/common_image_view.dart';
import 'package:demo_project/components/custom_elevated_button.dart';
import 'package:demo_project/components/mini_icon.dart';
import 'package:demo_project/core/colors.dart';
import 'package:demo_project/core/image_strings.dart';
import 'package:demo_project/core/responsive_sizes.dart';
import 'package:demo_project/core/strings.dart';
import 'package:demo_project/core/texts.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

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
              Column(
                children: [
                  Text(
                    StringConstants.signUpTo,
                    style: TextStyleUtil.k25genSans700(),
                  ),
                  Text(
                    StringConstants.signInSub,
                    style: TextStyleUtil.k15genSans500(
                      color: ColorUtil.shadowGrey20,
                    ),
                  ),
                ],
              ),
              50.kheightBox,

              _label(text: StringConstants.fullName),
              TextFormField(
                style: const TextStyle(color: ColorUtil.white),
                controller: controller.nameController,
                validator: controller.nameValidator,
                decoration: InputDecoration(
                  prefixIcon: MiniIcon(iconName: ImageConstants.profile),
                ),
              ),

              20.kheightBox,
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
                  obscuringCharacter: '*',
                  validator: controller.passwordValidator,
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

              20.kheightBox,
              _label(text: StringConstants.confirmpassword),
              Obx(
                () => TextFormField(
                  style: const TextStyle(color: ColorUtil.white),
                  controller: controller.confirmPasswordController,
                  validator: controller.confirmPasswordValidator,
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Obx(
                        () => Checkbox(
                          value: controller.checkBox.value,
                          onChanged: (value) {
                            controller.toggleCheckbox();
                          },
                        ),
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: StringConstants.terms,
                            style: TextStyle(
                              color: ColorUtil.shadowGrey40,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            children: [
                              TextSpan(
                                text: StringConstants.conditions,
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  decorationColor: ColorUtil.primary,
                                  color: ColorUtil.primary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Obx(
                    () => controller.checkboxError.value.isEmpty
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text(
                              controller.checkboxError.value,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 12,
                              ),
                            ),
                          ),
                  ),
                ],
              ),

              20.kheightBox,
              GradientButton(
                text: StringConstants.register,
                onPressed: controller.signup,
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
              StringConstants.alreadyHaveAnAccount,
              style: TextStyleUtil.k14genSans500(color: ColorUtil.shadowGrey40),
            ),
            InkWell(
              onTap: () {
                Get.offAllNamed(Routes.LOGIN);
              },
              child: Text(
                StringConstants.signIn,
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
