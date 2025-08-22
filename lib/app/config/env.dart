enum AppEnv { dev, staging, prod }

class AppConfig {
  final AppEnv env;
  final String apiBaseUrl;
  final bool enableLogging;
  const AppConfig({
    required this.env,
    required this.apiBaseUrl,
    required this.enableLogging,
  });

  factory AppConfig.fromDartDefine() {
    const envStr = String.fromEnvironment('ENV', defaultValue: 'dev');
    switch (envStr) {
      case 'prod':
        return const AppConfig(
          env: AppEnv.prod,
          apiBaseUrl: 'https://api.example.com',
          enableLogging: false,
        );
      case 'staging':
        return const AppConfig(
          env: AppEnv.staging,
          apiBaseUrl: 'https://staging.example.com',
          enableLogging: true,
        );
      default:
        return const AppConfig(
          env: AppEnv.dev,
          apiBaseUrl: 'https://api.escuelajs.co',
          enableLogging: true,
        );
    }
  }

  String get label => switch (env) {
    AppEnv.dev => 'DEV',
    AppEnv.staging => 'STG',
    AppEnv.prod => 'PROD',
  };
}
