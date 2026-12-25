import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:navis_push_worker/src/handlers/abstract_handler.dart';
import 'package:navis_push_worker/src/messages/messages.dart';
import 'package:navis_push_worker/src/push_notifier.dart';
import 'package:navis_push_worker/src/services/services.dart';
import 'package:worldstate_models/worldstate_models.dart';

class BaroHandler extends MessageHandler {
  new(this.traders);

  final List<Trader> traders;

  @override
  Future<void> notify(Send send, IdCache cache) async {
    for (final trader in traders.where((t) => t.isActive)) {
      final items = trader.inventory?.map((i) => i.name);
      if (items == null) continue;

      final bytes = utf8.encode(items.join());
      final digest = sha256.convert(bytes).toString();

      final activation = await cache.get(digest);
      if (activation != null) continue;

      final message = BaroMessage(trader);

      await send(message.topic, message.notification, 'ic_notification_baro');
      await cache.set(key: digest, value: trader.toMap(), expiry: trader.expiry);
    }
  }
}
