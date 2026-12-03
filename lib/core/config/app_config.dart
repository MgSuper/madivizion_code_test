class AppConfig {
  final String baseUrl;
  final String appName;

  const AppConfig({required this.baseUrl, required this.appName});

  factory AppConfig.defaults() {
    return const AppConfig(
      baseUrl: 'https://api.jdonuts.local',
      appName: "J'Donuts",
    );
  }
}
