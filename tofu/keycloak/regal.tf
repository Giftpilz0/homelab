# Regal makes users with the client role "admin" admins.
resource "keycloak_role" "regal_admin" {
  realm_id    = keycloak_realm.nixpi.id
  client_id   = keycloak_openid_client.clients["regal"].id
  name        = "admin"
  description = "Manages the music library"
}

resource "keycloak_group" "regal_admin" {
  realm_id = keycloak_realm.nixpi.id
  name     = "regal-admin"
}

resource "keycloak_group_roles" "regal_admin" {
  realm_id = keycloak_realm.nixpi.id
  group_id = keycloak_group.regal_admin.id
  role_ids = [keycloak_role.regal_admin.id]
}

resource "keycloak_group_memberships" "regal_admin" {
  realm_id = keycloak_realm.nixpi.id
  group_id = keycloak_group.regal_admin.id
  members  = ["moritz"]
}
