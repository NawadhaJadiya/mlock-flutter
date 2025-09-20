part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class InitialDelayCompletedEvent extends AuthEvent {}

class GoogleSignInRequestedEvent extends AuthEvent {}

class AuthCheckRequestedEvent extends AuthEvent {}

class SignOutRequestedEvent extends AuthEvent {}

class UpdateFcmTokenEvent extends AuthEvent {
  final String fcmToken;
  UpdateFcmTokenEvent(this.fcmToken);
}

class PhoneNumberSubmittedEvent extends AuthEvent {
  final String name;
  final String email;
  final String phoneNumber;
  PhoneNumberSubmittedEvent(this.name, this.email, this.phoneNumber);
}

class OtpSubmittedEvent extends AuthEvent {
  final String verificationId;
  final String otpCode;
  final String name;
  final String email;
  final String phoneNumber;
  OtpSubmittedEvent(
    this.verificationId,
    this.otpCode,
    this.name,
    this.email,
    this.phoneNumber,
  );
}

class OtpSentEvent extends AuthEvent {
  final String verificationId;
  OtpSentEvent(this.verificationId);
}
