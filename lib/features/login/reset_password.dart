import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';
import 'package:studymate_ai/features/services/providers/auth_providers.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  bool _isLoading = false;
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendResetLink() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email address.')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref.read(authServiceProvider).sendPasswordResetEmail(email);
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _emailSent = true;
      });
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      final message = error.code == 'invalid-email'
          ? 'Please enter a valid email address.'
          : (error.message ?? error.code);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (error) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Something went wrong: $error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: _emailSent ? _buildSuccess(context) : _buildForm(context),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => context.pop(),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20.w,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            16.horizontalSpace,
            Text(
              'Forgot Password?',
              style: context.textTheme.s22w500.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                letterSpacing: 0,
                height: 1.5,
              ),
            ),
          ],
        ),
        8.verticalSpace,
        Text(
          "Enter your email and we'll send you a link to reset your password.",
          style: context.textTheme.s16w400.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            height: 1.5,
          ),
        ),
        20.verticalSpace,
        AppFormField(
          controller: _emailController,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(16),
            child: AppSvgIcon(
              path: Assets.svgs.person.path,
              width: 18.w,
              height: 18.h,
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          hintText: 'Email address',
        ),

        AppButton(
          text: _isLoading ? 'Sending...' : 'Send Reset Link',
          backgroundColor: AppColors.primary,
          onPressed: _isLoading ? null : _sendResetLink,
        ),
      ],
    );
  }

  Widget _buildSuccess(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 64.w,
          width: 64.w,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.mark_email_read_outlined,
            size: 30.w,
            color: AppColors.primary,
          ),
        ),
        24.verticalSpace,
        Text(
          'Check your email',
          style: context.textTheme.s25w600.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            letterSpacing: 0,
            height: 1.5,
          ),
        ),
        8.verticalSpace,
        SizedBox(
          width: 300.w,
          child: Text(
            "If an account exists for ${_emailController.text.trim()}, you'll receive a password reset link shortly. Don't forget to check your spam folder.",
            style: context.textTheme.s16w400.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.5,
            ),
          ),
        ),
        const Spacer(),
        AppButton(
          text: 'Back to Login',
          backgroundColor: AppColors.primary,
          onPressed: () => context.pop(),
        ),
        16.verticalSpace,
        Center(
          child: GestureDetector(
            onTap: () => setState(() => _emailSent = false),
            child: Text(
              "Didn't get it? Try again",
              style: context.textTheme.s14w600.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
