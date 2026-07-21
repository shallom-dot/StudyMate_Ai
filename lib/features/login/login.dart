import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  bool isEnabled = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Welcome Back',
                    style: context.textTheme.s25w600.copyWith(
                      color: AppColors.lightBlack,
                      letterSpacing: 0,
                      height: 1.5,
                    ),
                  ),
                  5.horizontalSpace,
                  Text('👋', style: TextStyle(fontSize: 28.sp)),
                ],
              ),
              8.verticalSpace,
              SizedBox(
                width: 300.w,
                child: Text(
                  'Login to Continue your Reading\njourney',
                  style: context.textTheme.s16w500.copyWith(
                    color: AppColors.primaryText,
                    height: 1.5,
                  ),
                ),
              ),
              30.verticalSpace,
              AppFormField(
                backgroundColor: AppColors.white,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppSvgIcon(
                    path: Assets.svgs.person.path,
                    width: 18.w,
                    height: 18.h,
                    color: AppColors.borderLine,
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                hintText: 'Email address',
              ),
              AppFormField(
                backgroundColor: AppColors.white,
                obscureText: _obscurePassword,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppSvgIcon(
                    path: Assets.svgs.greylock.path,
                    width: 18.w,
                    height: 18.h,
                    color: AppColors.borderLine,
                  ),
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  child: AppSvgIcon(
                    path: _obscurePassword
                        ? Assets.svgs.eyeSlash.path
                        : Assets.svgs.eye.path,
                    color: AppColors.borderLine,
                    fit: BoxFit.scaleDown,
                    width: 18.w,
                    height: 18.h,
                  ),
                ),
                padding: 32.verticalSpace,
                hintText: 'password',
                controller: _passwordController,
                // validateFunction: Validators.password(),
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.next,
              ),
              GestureDetector(
                onTap: () {},
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Forgot Password?',
                    style: context.textTheme.s14w600.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              24.verticalSpace,
              AppButton(
                text: 'Login',
                backgroundColor: AppColors.primary,
                onPressed: () {
                context.pushReplacementNamed(AppRouter.home);
                },
              ),
              24.verticalSpace,
              Align(
                alignment: Alignment.center,
                child: Text(
                  'or continue with',
                  style: context.textTheme.s14w500.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ),
              24.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: 'Google',
                      backgroundColor: Colors.transparent,
                      foregroundColor: AppColors.primaryText,
                      borderColor: AppColors.borderLine,
                      leading: AppSvgIcon(
                        path: Assets.svgs.googleLogo.path,
                        width: 30.w,
                        height: 30.h,
                      ),
                      onPressed: () {},
                    ),
                  ),

                  8.horizontalSpace,

                  Expanded(
                    child: AppButton(
                      text: 'Apple',
                      backgroundColor: Colors.transparent,
                      foregroundColor: AppColors.primaryText,
                      borderColor: AppColors.borderLine,
                      leading: Icon(
                        Icons.apple,
                        color: Colors.black,
                        size: 35.h,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            50.verticalSpace,
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: context.textTheme.s14w500.copyWith(
                        color: AppColors.grey,
                      ),
                    ),

                    4.horizontalSpace,

                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Sign Up',
                        style: context.textTheme.s14w600.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
