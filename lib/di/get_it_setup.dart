import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'get_it_setup.config.dart';

@InjectableInit()
void configureDependencies() => GetIt.instance.init();