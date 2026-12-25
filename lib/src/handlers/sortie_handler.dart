import 'package:navis_push_worker/src/handlers/abstract_handler.dart';
import 'package:navis_push_worker/src/messages/sortie_message.dart';
import 'package:navis_push_worker/src/push_notifier.dart';
import 'package:navis_push_worker/src/services/services.dart';
import 'package:worldstate_models/worldstate_models.dart';

class SortieHandler extends MessageHandler {
  new(this.sortie);

  final Sortie sortie;

  @override
  Future<void> notify(Send send, IdCache cache) async {
    final activation = await cache.get(sortie.id);
    if (activation != null) return;

    final message = SortieMessage(sortie);

    await send(message.topic, message.notification);
    await cache.set(key: sortie.id, value: sortie.toMap(), expiry: sortie.expiry);
  }
}
