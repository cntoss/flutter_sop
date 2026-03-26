// SOP Reference: 05-networking.md
//
// All API endpoints defined as static constants.
// Endpoints do not include base URL and do not start with '/'.

class Endpoints {
  Endpoints._();

  // Users
  static const String users = '/users';
  static const String userById = '/users'; // append /{id}
}
