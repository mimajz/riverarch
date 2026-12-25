import 'package:mason/mason.dart';

void run(HookContext context) {
  // Read vars.
  final backend = context.vars['backend'];

  // Use the `Logger` instance.
  context.logger.info('backend: $backend!');
  context.vars['useAppWrite'] = backend == 'appwrite';

  final database = context.vars['database'];
  context.logger.info('database: $database!');
  // Mutually exclusive database backends (enum prompt).
  context.vars['useHive'] = database == 'hive';
  context.vars['useDrift'] = database == 'drift';

  final phoneOnly = context.vars['phoneOnly'] == true;
  context.logger.info('phoneOnly: $phoneOnly!');
}
