import 'package:drift/drift.dart' as drift;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/features/auth/domain/entities/member.dart';

import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({
    required db.AppDatabase database,
    required FlutterSecureStorage secureStorage,
  }) : _database = database,
       _secureStorage = secureStorage;

  final db.AppDatabase _database;
  final FlutterSecureStorage _secureStorage;

  static const demoOtp = '123456';
  static const _sessionKey = 'auth_phone';

  static const _requestDelay = Duration(seconds: 1);

  Future<void> _simulateRequest() => Future<void>.delayed(_requestDelay);

  Member _toEntity(db.Member data) {
    return Member(
      id: data.id,
      phone: data.phone,
      firstName: data.firstName,
      lastName: data.lastName,
      dateOfBirth: data.dateOfBirth,
      points: data.points,
      tier: data.tier,
    );
  }

  Future<Member?> _findMember(String phone) async {
    final result = await (_database.select(
      _database.members,
    )..where((member) => member.phone.equals(phone))).getSingleOrNull();

    return result == null ? null : _toEntity(result);
  }

  @override
  Future<void> requestOtp(String phone) async {
    await _simulateRequest();
    // No SMS is sent. Use the demo OTP: 123456.
  }

  @override
  Future<bool> verifyOtp(String phone, String code) async {
    await _simulateRequest();
    return code == demoOtp;
  }

  @override
  Future<Member?> login(String phone) async {
    await _simulateRequest();

    final member = await _findMember(phone);

    if (member == null) return null;

    await _secureStorage.write(key: _sessionKey, value: member.phone);

    return member;
  }

  @override
  Future<Member> register({
    required String phone,
    required String firstName,
    String? lastName,
    required DateTime dateOfBirth,
  }) async {
    await _simulateRequest();

    final existing = await _findMember(phone);

    if (existing != null) {
      throw StateError('This phone number is already registered.');
    }

    await _database
        .into(_database.members)
        .insert(
          db.MembersCompanion.insert(
            phone: phone,
            firstName: firstName.trim(),
            lastName: drift.Value(
              lastName == null || lastName.trim().isEmpty
                  ? null
                  : lastName.trim(),
            ),
            dateOfBirth: dateOfBirth,
            createdAt: DateTime.now(),
          ),
        );

    final member = await _findMember(phone);

    if (member == null) {
      throw StateError('Unable to load the registered member.');
    }

    await _secureStorage.write(key: _sessionKey, value: member.phone);

    return member;
  }

  @override
  Future<Member?> getCurrentMember() async {
    final phone = await _secureStorage.read(key: _sessionKey);

    if (phone == null) {
      return null;
    }

    return _findMember(phone);
  }

  @override
  Future<void> logout() async {
    await _secureStorage.delete(key: _sessionKey);
  }
}
