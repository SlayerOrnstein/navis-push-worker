import 'dart:async';
import 'dart:convert';

import 'package:shorebird_redis_client/shorebird_redis_client.dart';

abstract class IdCache {
  FutureOr<Object?> get(String key);

  FutureOr<void> set({required String key, required Object value, required DateTime expiry});
}

class RedisIdCache implements IdCache {
  new(RedisClient client) : _client = client;

  final RedisClient _client;

  @override
  Future<Object?> get(String key) => _client.get(key: key);

  @override
  Future<void> set({required String key, required Object value, required DateTime expiry}) async {
    final now = DateTime.timestamp();
    await _client.set(key: key, value: json.encode(value), ttl: now.difference(expiry));
  }

  Future<void> store(String key, String value) async {
    await _client.set(key: key, value: value);
  }
}
