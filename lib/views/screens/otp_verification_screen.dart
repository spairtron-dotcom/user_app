import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:udayraj_app/views/screens/home_screen.dart';

/// SalonMate — Figma OTP / Verify Your Identity.
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({
    super.key,
    this.maskedPhone = '071*****05',
  });

  final String maskedPhone;

  static const Color accentBlue = Color(0xFF2D60FF);
  static const Color otpBoxFill = Color(0xFFF3F4F6);
  static const Color bodyGrey = Color(0xFF6B7280);

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _length = 4;
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_length, (_) => TextEditingController());
    _focusNodes = List.generate(_length, (_) => FocusNode());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onDigitChanged(int index, String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 1) {
      _fillFromPaste(index, digits);
      return;
    }
    final char = digits.isEmpty ? '' : digits[digits.length - 1];
    _controllers[index].value = TextEditingValue(
      text: char,
      selection: TextSelection.collapsed(offset: char.length),
    );
    setState(() {});
    if (char.isNotEmpty && index < _length - 1) {
      _focusNodes[index + 1].requestFocus();
    }
  }

  void _fillFromPaste(int startIndex, String digits) {
    var i = startIndex;
    final onlyDigits = digits.replaceAll(RegExp(r'\D'), '');
    for (var k = 0; k < onlyDigits.length && i < _length; k++) {
      _controllers[i].text = onlyDigits[k];
      i++;
    }
    setState(() {});
    if (i < _length) {
      _focusNodes[i].requestFocus();
    } else {
      _focusNodes[_length - 1].requestFocus();
      FocusScope.of(context).unfocus();
    }
  }

  void _onKey(int index, KeyEvent event) {
    if (event is! KeyDownEvent) return;
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        _focusNodes[index - 1].requestFocus();
        _controllers[index - 1].clear();
        setState(() {});
      }
    }
  }

  bool get _otpComplete =>
      _controllers.every((c) => c.text.length == 1);

  String get _code =>
      _controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    const boxSize = 56.0;
    const gap = 12.0;
    const radius = 12.0;
    const buttonRadius = 14.0;
    const errorRed = Color(0xFFDC2626);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    color: Colors.black87,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Verify Your Identity',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.grey.shade900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  "We've sent a 4-digit code to ${widget.maskedPhone}\n"
                  'Please enter it below.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.45,
                    color: OtpVerificationScreen.bodyGrey,
                  ),
                ),
                const SizedBox(height: 36),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_length, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < _length - 1 ? gap : 0,
                      ),
                      child: SizedBox(
                        width: boxSize,
                        height: boxSize,
                        child: Focus(
                          onKeyEvent: (node, event) {
                            _onKey(index, event);
                            return KeyEventResult.ignored;
                          },
                          child: TextField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF111827),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: InputDecoration(
                              counterText: '',
                              filled: true,
                              fillColor: OtpVerificationScreen.otpBoxFill,
                              contentPadding: EdgeInsets.zero,
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(radius),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(radius),
                                borderSide: _hasError
                                    ? const BorderSide(
                                        color: errorRed,
                                        width: 1.5,
                                      )
                                    : BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(radius),
                                borderSide: _hasError
                                    ? const BorderSide(
                                        color: errorRed,
                                        width: 2,
                                      )
                                    : const BorderSide(
                                        color:
                                            OtpVerificationScreen.accentBlue,
                                        width: 2,
                                      ),
                              ),
                            ),
                            onChanged: (v) => _onDigitChanged(index, v),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                if (_hasError) ...[
                  const Text(
                    'The code you entered is incorrect.\nPlease try again.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: errorRed,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 18),
                ] else
                  const SizedBox(height: 28),
                Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 15,
                      color: OtpVerificationScreen.bodyGrey,
                    ),
                    children: [
                      const TextSpan(text: "Didn't receive a code? "),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Code sent again'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          child: const Text(
                            'Resend',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: OtpVerificationScreen.accentBlue,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                SizedBox(
                  height: 54,
                  child: FilledButton(
                    onPressed: _otpComplete
                        ? () {
                            FocusScope.of(context).unfocus();
                            if (_code == '1234') {
                              setState(() {
                                _hasError = false;
                              });
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute<void>(
                                  builder: (context) => const HomeScreen(),
                                ),
                                (route) => false,
                              );
                            } else {
                              setState(() {
                                _hasError = true;
                              });
                            }
                          }
                        : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: OtpVerificationScreen.accentBlue,
                      disabledBackgroundColor:
                          OtpVerificationScreen.accentBlue.withValues(
                              alpha: 0.45),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(buttonRadius),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: const Text('Continue'),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
