import 'package:jdonuts/features/auth/domain/entities/member.dart';

abstract interface class AuthRepository {
  Future<void> requestOtp(String phone);

  Future<bool> verifyOtp(String phone, String code);

  Future<Member?> login(String phone);

  Future<Member> register({
    required String phone,
    required String firstName,
    String? lastName,
    required DateTime dateOfBirth,
  });

  Future<Member?> getCurrentMember();

  Future<void> logout();
}
