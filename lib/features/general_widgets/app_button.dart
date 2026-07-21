import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:studymate_ai/config/utils/colors.dart';

class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.loading = false,
    this.enabled = true,
    this.height = 52,
    this.width = double.infinity,
    this.borderRadius = 12,
    this.backgroundColor = AppColors.primaryDark1,
    this.foregroundColor = Colors.white,
    this.borderColor = Colors.transparent,
    this.disabledBackgroundColor = const Color(0xFFE5E7EB),
    this.disabledForegroundColor = const Color(0xFF9CA3AF),
    this.leading,
    this.trailing,
    this.padding,
    this.textStyle,
  });

  final String text;
  final VoidCallback? onPressed;

  final bool loading;
  final bool enabled;

  final double height;
  final double width;
  final double borderRadius;

  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;

  final Color disabledBackgroundColor;
  final Color disabledForegroundColor;

  final Widget? leading;
  final Widget? trailing;

  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  bool get _isEnabled =>
      widget.enabled &&
      !widget.loading &&
      widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final background =
        _isEnabled ? widget.backgroundColor : widget.disabledBackgroundColor;

    final foreground =
        _isEnabled ? widget.foregroundColor : widget.disabledForegroundColor;

    return AnimatedScale(
      duration: const Duration(milliseconds: 100),
      scale: _pressed ? .97 : 1,
      child: SizedBox(
        width: widget.width,
        height: widget.height.h,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(widget.borderRadius.r),
          child: Ink(
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
              border: Border.all(
                color: widget.borderColor,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(widget.borderRadius.r),
              onTap: !_isEnabled
                  ? null
                  : () {
                      HapticFeedback.lightImpact();
                      widget.onPressed?.call();
                    },
              onTapDown: (_) {
                if (_isEnabled) {
                  setState(() => _pressed = true);
                }
              },
              onTapUp: (_) {
                if (mounted) {
                  setState(() => _pressed = false);
                }
              },
              onTapCancel: () {
                if (mounted) {
                  setState(() => _pressed = false);
                }
              },
              child: Padding(
                padding: widget.padding ??
                    EdgeInsets.symmetric(horizontal: 20.w),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: widget.loading
                        ? SizedBox(
                            width: 22.r,
                            height: 22.r,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: foreground,
                            ),
                          )
                        : Row(
                            key: const ValueKey('button_content'),
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (widget.leading != null) ...[
                                widget.leading!,
                                SizedBox(width: 8.w),
                              ],
                              Flexible(
                                child: Text(
                                  widget.text,
                                  textAlign: TextAlign.center,
                                  overflow: TextOverflow.ellipsis,
                                  style: widget.textStyle ??
                                      TextStyle(
                                        color: foreground,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                              if (widget.trailing != null) ...[
                                SizedBox(width: 8.w),
                                widget.trailing!,
                              ],
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}