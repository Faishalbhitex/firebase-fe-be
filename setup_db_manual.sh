#!/bin/bash
echo "Buat folder dan init database postgres di prefix.."
mkdir -p $PREFIX/pgsql
initdb -D $PREFIX/pgsql/data
echo "unix_socket_directories = '$PREFIX/pgsql'" >> $PREFIX/pgsql/data/postgresql.conf
PGDATA=$PREFIX/pgsql/data
PGHOST=$PREFIX/pgsql
echo "Setup sukses.."
sleep 3
echo "Running server postgresql.."
pg_ctl -D $PGDATA start
echo "Cek status: pg_ctl -D $PGDATA or PGDATA status"
echo "Buka psql: psql -h $PGHOST or PGHOST -d postgres"