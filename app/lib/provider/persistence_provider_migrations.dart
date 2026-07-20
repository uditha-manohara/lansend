part of 'persistence_provider.dart';

const _latestVersion = 4;

Future<void> _runMigrations(int from) async {
  switch (from) {
    case 1:
      await _migrate2();
      await _migrate3();
      await _migrate4();
      await SharedPreferencesStorePlatform.instance.setValue('Int', 'flutter.$_version', 4);
      break;
    case 2:
      await _migrate3();
      await _migrate4();
      await SharedPreferencesStorePlatform.instance.setValue('Int', 'flutter.$_version', 4);
      break;
    case 3:
      await _migrate4();
      await SharedPreferencesStorePlatform.instance.setValue('Int', 'flutter.$_version', 4);
      break;
  }
}

/// Replaces names created by the former adjective-and-fruit generator while
/// preserving names that the user entered themselves.
Future<void> _migrate4() async {
  _logger.info('Migrating to LANSend callsigns');
  final store = SharedPreferencesStorePlatform.instance;
  final values = await store.getAll();
  final alias = values['flutter.$_aliasKey'] as String?;
  if (isLegacyGeneratedAlias(alias)) {
    await store.setValue('String', 'flutter.$_aliasKey', generateRandomAlias());
  }
}

Future<void> _migrate2() async {
  _logger.info('Migrating to version 2');
  if (SharedPreferencesStorePlatform.instance is! SharedPreferencesPortable) {
    await enableContextMenu();
  }
}

/// Gives existing LANSend installs a single-instance identity and default port
/// that are independent from LocalSend settings imported by early builds.
Future<void> _migrate3() async {
  _logger.info('Migrating LANSend identity to version 3');
  final store = SharedPreferencesStorePlatform.instance;
  final values = await store.getAll();
  final storedPort = values['flutter.$_portKey'] as int?;

  await store.setValue('String', 'flutter.$_showToken', const Uuid().v4());
  if (storedPort == null || storedPort == defaultPort) {
    await store.setValue('Int', 'flutter.$_portKey', LANSendBrand.defaultTransferPort);
  }
}
