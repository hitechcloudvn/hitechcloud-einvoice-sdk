// Example: credentials come from HITECHCLOUD_EINVOICE_KEY / HITECHCLOUD_EINVOICE_SECRET.
// Run: dart run example/example.dart
import 'package:hitechcloud_einvoice/hitechcloud_einvoice.dart';

Future<void> main() async {
  final client = Einvoice();
  try {
    final result = await client.account.ping();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
