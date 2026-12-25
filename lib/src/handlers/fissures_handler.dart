import 'package:navis_push_worker/src/handlers/abstract_handler.dart';
import 'package:navis_push_worker/src/messages/messages.dart';
import 'package:navis_push_worker/src/push_notifier.dart';
import 'package:navis_push_worker/src/services/services.dart';
import 'package:worldstate_models/worldstate_models.dart';

class FissuresHandler extends MessageHandler {
  new(this.fissures);

  final List<VoidFissure> fissures;

  @override
  Future<void> notify(Send send, IdCache cache) async {
    for (final fissure in fissures.where((i) => i.isActive)) {
      final activation = await cache.get(fissure.id);
      if (activation != null) continue;

      final message = FissureMessage(fissure);

      await send(message.topic, message.notification, 'ic_notification_fissure');
      await cache.set(key: fissure.id, value: fissure.toMap(), expiry: fissure.expiry);
    }
  }
}
