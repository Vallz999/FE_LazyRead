class RoleHelper {
  static bool isAdmin(String role) => role == 'ADMIN';
  static bool isMember(String role) => role == 'MEMBER';
  static bool isGuest(String role) => role == 'GUEST';
}
