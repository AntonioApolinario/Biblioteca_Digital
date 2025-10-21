
set -e

# Comando para remover o arquivo PID anterior
rm -f /app/tmp/pids/server.pid

exec "$@"
