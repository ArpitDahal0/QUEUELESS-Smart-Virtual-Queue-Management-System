import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';

// Logo: navy square with ring and ticket + QUEUELESS text
class AppLogo extends StatelessWidget {
  final double iconSize;
  final double textSize;

  const AppLogo({super.key, this.iconSize = 32, this.textSize = 22});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Navy rounded square (matches the Figma logo)
        Container(
          width: iconSize * 1.6,
          height: iconSize * 1.6,
          decoration: BoxDecoration(
            color: AppColors.navy,
            borderRadius: BorderRadius.circular(iconSize * 0.45),
          ),
          // Stack puts the ring and the ticket on top of each other
          child: Stack(
            alignment: Alignment.center,
            children: [
              // The blue ring (75% filled)
              SizedBox(
                width: iconSize * 1.2,
                height: iconSize * 1.2,
                child: CircularProgressIndicator(
                  value: 0.75,
                  strokeWidth: iconSize * 0.09,
                  color: AppColors.primaryBlue,
                  backgroundColor: Colors.white24,
                ),
              ),
              // The ticket icon in the middle
              Icon(
                Icons.confirmation_number_outlined,
                size: iconSize * 0.6,
                color: Colors.white,
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'QUEUELESS',
          style: TextStyle(
            color: AppColors.navy,
            fontSize: textSize,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

// Big blue button
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

// Button with a border and white background
class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.primaryBlue,
          side: const BorderSide(color: AppColors.primaryBlue),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

// Back arrow at the top of a screen
class BackButtonRow extends StatelessWidget {
  const BackButtonRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: AppColors.navy),
        ),
      ],
    );
  }
}

// Text field with a label above it
class AppTextField extends StatelessWidget {
  final String label;
  final String hint;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF98A2B3)),
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}

// Text with a clickable blue part, e.g. "New to QUEUELESS? Create account"
class LinkText extends StatelessWidget {
  final String prefix;
  final String linkLabel;
  final VoidCallback onTap;

  const LinkText({
    super.key,
    required this.prefix,
    required this.linkLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            '$prefix ',
            style: const TextStyle(color: Color(0xFF667085), fontSize: 14),
          ),
          InkWell(
            onTap: onTap,
            child: Text(
              linkLabel,
              style: const TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
