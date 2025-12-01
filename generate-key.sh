export ACCESS_SECRET_KEY=$(openssl rand -hex 32)
echo "Generated random access secret key: $ACCESS_SECRET_KEY"
export REFRESH_SECRET_KEY=$(openssl rand -hex 32)
echo "Generated random refresh secret key: $REFRESH_SECRET_KEY"
exec "$@"