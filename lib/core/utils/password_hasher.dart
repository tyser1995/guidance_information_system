import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

class PasswordHasher {
  static String generateSalt([int length = 32]) {
    final random = Random.secure();
    final saltBytes = List<int>.generate(length, (_) => random.nextInt(256));
    return base64Url.encode(saltBytes);
  }

  static String hash(String password, String salt) {
    final codec = utf8;
    final key = codec.encode(password + salt);
    final digest = sha256.convert(key);
    return digest.toString();
  }

  static bool verify(String password, String salt, String storedHash) {
    final computed = hash(password, salt);
    return computed == storedHash;
  }
}
