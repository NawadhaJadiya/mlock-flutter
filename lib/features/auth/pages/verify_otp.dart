import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mlock_flutter/features/auth/bloc/auth_bloc.dart';
import 'package:pinput/pinput.dart'; // for 6-box OTP input

class OtpPage extends StatefulWidget {
  final String verificationId; // passed from phone input page
  final String name;
  final String email;
  final String phoneNumber;
  const OtpPage({
    Key? key,
    required this.verificationId,
    required this.name,
    required this.email,
    required this.phoneNumber,
  }) : super(key: key);

  @override
  _OtpPageState createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController _otpController = TextEditingController();
  bool _loading = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          Navigator.pushReplacementNamed(context, '/home');
        } else if (state.status == AuthStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error ?? "Something went wrong")),
          );
        }
      },

      child: Scaffold(
        appBar: AppBar(
          title: const Text("Verify OTP"),
          backgroundColor: theme.colorScheme.primary,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Enter the 6-digit OTP sent to your phone",
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              Pinput(
                controller: _otpController,
                length: 6,
                defaultPinTheme: PinTheme(
                  width: 50,
                  height: 50,
                  textStyle: TextStyle(
                    fontSize: 20,
                    color: theme.colorScheme.onPrimary,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Submit Button
              ElevatedButton(
                onPressed: () {
                  if (_otpController.text.length < 6) {
                    SnackBar(content: Text("Enter the complete OTP"));
                    return;
                  }

                  setState(() => _loading = true);

                  context.read<AuthBloc>().add(
                    OtpSubmittedEvent(
                      widget.verificationId,
                      _otpController.text,
                      widget.name,
                      widget.email,
                      widget.phoneNumber,
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child:
                    _loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Submit OTP"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
