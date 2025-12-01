ACCESS_SECRET_KEY=$(openssl rand -hex 32)
REFRESH_SECRET_KEY=$(openssl rand -hex 32)

# Записываем ключи в .env файл
echo "ACCESS_SECRET_KEY=${ACCESS_SECRET_KEY}" > .env
echo "REFRESH_SECRET_KEY=${REFRESH_SECRET_KEY}" >> .env

echo "Generated random access secret key: ${ACCESS_SECRET_KEY}"
echo "Generated random refresh secret key: ${REFRESH_SECRET_KEY}"
exec "$@"