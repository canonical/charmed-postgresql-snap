#!/bin/bash

set -eo pipefail

if [ -z "${SNAP}" ]; then
    exec /usr/bin/prometheus-pgbackrest-exporter \
        --backrest.config="/etc/pgbackrest.conf" "$@"
else
    # For security measures, daemons should not be run as sudo.
    # Execute pgbackrest_exporter as the non-sudo user: _daemon_.
    exec "${SNAP}/usr/bin/setpriv" \
        --clear-groups \
        --reuid _daemon_ \
        --regid _daemon_ \
        -- \
        "${SNAP}/usr/bin/prometheus-pgbackrest-exporter" \
        --backrest.config="/var/snap/charmed-postgresql/current/etc/pgbackrest/pgbackrest.conf" "$@"
fi

