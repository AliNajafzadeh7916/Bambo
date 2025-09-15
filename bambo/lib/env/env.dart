import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'API_X_KEY', obfuscate: true)
  static final String apiKey = _Env.apiKey;

  @EnviedField(varName: 'IP', obfuscate: true)
  static final String ip = _Env.ip;

  @EnviedField(varName: 'PORT', obfuscate: true)
  static final String port = _Env.port;

  @EnviedField(varName: 'DOMAIN', obfuscate: true)
  static final String domain = _Env.domain;

  @EnviedField(varName: 'API_ROUTE', obfuscate: true)
  static final String apiRoute = _Env.apiRoute;

  @EnviedField(varName: 'GENERAL_API_ROUTE', obfuscate: true)
  static final String generalApiRoute = _Env.generalApiRoute;
}
