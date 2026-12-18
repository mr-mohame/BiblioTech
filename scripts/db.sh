# #!/bin/zsh

# # Ouvrir PostgreSQL
# function db() {
#     docker exec -it bibliotech-db psql -U admin -d bibliotech_test
# }

# # Exécuter schema.sql
# function dbschema() {
#     docker exec -i bibliotech-db psql -v ON_ERROR_STOP=1 -U admin -d bibliotech_test < sql/schema.sql
# }