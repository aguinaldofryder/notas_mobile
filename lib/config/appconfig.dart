abstract final class AppConfig {
  static const appName = 'Notas';
  static const keycloakClientId = String.fromEnvironment('KEYCLOAK_CLIENT_ID');
  static const keycloakIssuer = String.fromEnvironment('KEYCLOAK_ISSUER');
  static const keycloakRedirectUri = String.fromEnvironment(
    'KEYCLOAK_REDIRECT_URI',
  );
}
