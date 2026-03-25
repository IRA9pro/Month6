import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:month6/data/injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
void configureDependencies() => getIt.init();
