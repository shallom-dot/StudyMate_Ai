import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';
import 'package:studymate_ai/features/services/providers/auth_providers.dart';
import 'package:studymate_ai/features/signup/widgets/or_divider.dart';
import 'package:studymate_ai/gen/assets.gen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _obscurePassword = true;

  bool isEnabled = false;

  Future<void> _signUp() async {
    final fullName = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (fullName.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    await ref
        .read(authProvider.notifier)
        .signUp(email, password, fullName: fullName);
  }

  InputDecoration _borderlessDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide.none,
    );

    return InputDecoration(
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      hintText: hintText,
      hintStyle: context.textTheme.s14w400.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      suffixIcon: suffixIcon,
      border: border,
      enabledBorder: border,
      focusedBorder: border,
      errorBorder: border,
      focusedErrorBorder: border,
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<User?>>(authProvider, (previous, next) {
      next.when(
        data: (user) {
          if (user != null && mounted) {
            context.replaceAll(AppRouter.home);
          }
        },
        loading: () {},
        error: (error, stackTrace) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Sign up failed: $error')));
        },
      );
    });

    final isLoading = ref.watch(authProvider).isLoading;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create an account',
                style: context.textTheme.s22w500.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                  letterSpacing: 0,
                  height: 1.5,
                ),
              ),
              RichText(
                text: TextSpan(
                  text: 'Already have an account? ',
                  style: context.textTheme.s12w400.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1.5,
                  ),
                  children: [
                    TextSpan(
                      text: 'Log in',
                      style: context.textTheme.s12w400.copyWith(
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          context.pushNamed(AppRouter.login);
                        },
                    ),
                  ],
                ),
              ),
              8.verticalSpace,

              30.verticalSpace,
              AppFormField(
                label: 'Full Name',
                decoration: _borderlessDecoration(hintText: 'Enter your name'),
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                controller: _nameController,
              ),

              AppFormField(
                label: 'Email Address',
                decoration: _borderlessDecoration(hintText: 'Email address'),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                controller: _emailController,
              ),

              AppFormField(
                label: 'Password',
                decoration: _borderlessDecoration(
                  hintText: 'Password',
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
                      color: Theme.of(context).colorScheme.outlineVariant,
                      fit: BoxFit.scaleDown,
                      width: 18.w,
                      height: 18.h,
                    ),
                  ),
                ),
                obscureText: _obscurePassword,
                padding: 32.verticalSpace,
                controller: _passwordController,
                keyboardType: TextInputType.visiblePassword,
                textInputAction: TextInputAction.next,
              ),
              40.verticalSpace,
              AppButton(
                text: isLoading ? 'Creating account...' : 'Sign Up',
                backgroundColor: AppColors.primary,
                onPressed: isLoading ? null : _signUp,
              ),
              28.verticalSpace,
              OrDividerText(),
              28.verticalSpace,
              AppButton(
                text: isLoading ? 'Please wait...' : 'Google',
                backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                foregroundColor: Theme.of(context).colorScheme.onSurface,
                leading: AppSvgIcon(
                  path: Assets.svgs.googleLogo.path,
                  width: 30.w,
                  height: 30.h,
                ),
                onPressed: isLoading
                    ? null
                    : () {
                        ref.read(authProvider.notifier).signInWithGoogle();
                      },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
