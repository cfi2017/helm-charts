# Stalwart mail server

All-in-one secure mail & collaboration server (SMTP, IMAP, JMAP) with web
administration.

By default the chart generates a `username:password` admin credential and
reuses it on upgrades via Helm lookup. For GitOps rendering or a credential
managed outside Helm, use an existing Secret (recommended) as follows. Remove
the `STALWART_RECOVERY_ADMIN` environment after initial setup because it acts
as a break-glass admin that bypasses 2FA.

Create a stable admin secret before installation (do not commit it):

```sh
kubectl create secret generic stalwart-admin \
  --from-literal=recovery-admin="admin:$(openssl rand -base64 24)"
helm install stalwart ./charts/stalwart --set admin.existingSecret=stalwart-admin
```

The default single replica uses RocksDB on a PVC mounted at
`/var/lib/stalwart`. The JSON file at `/etc/stalwart/config.json` only selects
the datastore; all other settings are managed as JMAP objects through the web
admin and live in the datastore. Recreate-free updates rely on the StatefulSet
identity, so do not switch to a Deployment without migrating storage first.
Disabling persistence loses the database, blobs, and accounts on pod
replacement.

For production, replace `config` with a PostgreSQL or MySQL datastore object
and supply credentials through an `envFrom` Secret reference using the
`{"@type": "EnvironmentVariable", "variableName": "STALWART_PG_PASSWORD"}`
form. The container binds privileged ports (25, 465, 993, 443) through the
`NET_BIND_SERVICE` capability; on clusters enforcing the restricted Pod
Security Standard add it via `securityContext` supplements and keep
`runAsUser: 2000` to match the image user. Expose the `smtp`, `smtps`,
`submission`, `imaps`, and `sieve` services through a LoadBalancer or
transparent NAT so MX hosts can reach port 25. Keep the `mgmt` listener
(8080) cluster-internal; it serves setup/recovery and the unauthenticated
health endpoints.

Enable `httpRoute.enabled`, configure `parentRefs` and `hostnames`, and
provide a Gateway with TLS termination for the web admin and JMAP endpoint.
Gateway API CRDs and a controller must already be installed. Mail protocols
are TLS-terminated by Stalwart itself; upload certificates through the web
admin or reference mounted Secrets via the datastore configuration.

All settings (domains, accounts, listeners, TLS) are configured through the
web admin at `/admin` afterward. See https://stalw.art/docs/ for the full
configuration reference.
