import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/extensions/navigation_extension.dart';
import 'package:studymate_ai/config/extensions/texttheme_extension.dart';
import 'package:studymate_ai/config/router/router.dart';
import 'package:studymate_ai/config/utils/colors.dart';
import 'package:studymate_ai/features/general_widgets/app_button.dart';
import 'package:studymate_ai/features/general_widgets/app_svg_icon.dart';
import 'package:studymate_ai/features/general_widgets/app_textfield.dart';
import 'package:studymate_ai/features/services/providers/auth_providers.dart';
import 'package:studymate_ai/gen/assets.gen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _passwordController = TextEditingController();
   final TextEditingController _emailController = TextEditingController();
  bool _obscurePassword = true;
  final _rememberDeviceNotifier = ValueNotifier<bool>(false);
  bool isEnabled = false;
  

   @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _rememberDeviceNotifier.dispose();
    super.dispose();
  }
  

 Future<void> _login() async {
  debugPrint('Current user before login: ${FirebaseAuth.instance.currentUser?.email}');
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    await ref.read(authProvider.notifier).signIn(email, password);
  }


  @override
  Widget build(BuildContext context) {
     ref.listen<AsyncValue<User?>>(authProvider, (previous, next) {
      next.when(
        data: (user) {
          if (user != null && mounted) {
            context.replaceAll(AppRouter.home, );
          }
        },
        loading: () {},
        error: (error, stackTrace) {
          final message = error is FirebaseAuthException
              ? (error.message ?? error.code)
              : error.toString();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Login failed: $message')));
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Welcome Back',
                    style: context.textTheme.s25w600.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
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
                    color: Theme.of(context).colorScheme.onSurface,
                    height: 1.5,
                  ),
                ),
              ),
              30.verticalSpace,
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
                textInputAction: TextInputAction.next,
                hintText: 'Email address',
              ),
              AppFormField(
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                obscureText: _obscurePassword,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppSvgIcon(
                    path: Assets.svgs.greylock.path,
                    width: 18.w,
                    height: 18.h,
                    color: Theme.of(context).colorScheme.outlineVariant,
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
                    color: Theme.of(context).colorScheme.outlineVariant,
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

              ValueListenableBuilder<bool>(
                valueListenable: _rememberDeviceNotifier,
                builder: (context, rememberDevice, _) {
                  return GestureDetector(
                    onTap: () {},
                    // onTap: () async {
                    //   final newRememberMe = !rememberDevice;
                    //   _rememberDeviceNotifier.value = newRememberMe;
                    //   await ref
                    //       .read(loginNotifierProvider.notifier)
                    //       .saveRememberMe(newRememberMe);
                    //   await ref
                    //       .read(userRepositoryProvider)
                    //       .saveCurrentState(
                    //         newRememberMe
                    //             ? CurrentState.loggedIn
                    //             : CurrentState.onboarded,
                    //       );
                    //   ref.invalidate(userRepositoryProvider);
                    // },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 20.w,
                              height: 20.h,
                              decoration: BoxDecoration(
                                color: rememberDevice
                                    ? AppColors.primary
                                    : AppColors.white,
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: rememberDevice
                                      ? AppColors.primary
                                      : Theme.of(context).colorScheme.outlineVariant,
                                  width: 1.5,
                                ),
                              ),
                              child: rememberDevice
                                  ? const Icon(
                                      Icons.check,
                                      size: 14,
                                      color: AppColors.primary,
                                    )
                                  : null,
                            ),
                            8.horizontalSpace,
                            Text(
                              'Remember me',
                              style: context.textTheme.s12w400.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () => context.pushNamed(AppRouter.resetPassword),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'Forgot Password?',
                              style: context.textTheme.s12w400.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              24.verticalSpace,
              AppButton(
             text: isLoading ? 'Logging in...' : 'Login',
                backgroundColor: AppColors.primary,
                onPressed: isLoading ? null : _login,
              ),
              24.verticalSpace,
              Align(
                alignment: Alignment.center,
                child: Text(
                  'or continue with',
                  style: context.textTheme.s14w500.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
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
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                      borderColor: Theme.of(context).colorScheme.outlineVariant,
                      leading: AppSvgIcon(
                        path: Assets.svgs.googleLogo.path,
                        width: 30.w,
                        height: 30.h,
                      ),
                      onPressed: 
                      isLoading
                          ? null
                          : () {
                              ref
                                  .read(authProvider.notifier)
                                  .signInWithGoogle();
                            },
                  
                      
                     // () {},
                    ),
                  ),

                  8.horizontalSpace,

                  Expanded(
                    child: AppButton(
                      text: 'Apple',
                      backgroundColor: Colors.transparent,
                      foregroundColor: Theme.of(context).colorScheme.onSurface,
                      borderColor: Theme.of(context).colorScheme.outlineVariant,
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
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),

                    4.horizontalSpace,

                    GestureDetector(
                      onTap: () {
                        context.pushNamed(AppRouter.signUp);
                      },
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
