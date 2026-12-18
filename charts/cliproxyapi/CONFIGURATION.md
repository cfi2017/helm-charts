# CLIProxyAPI gateway and dashboard

OpenAI-compatible LLM gateway (CLIProxyAPI) with the cliproxyapi-dashboard
management UI, a bundled PostgreSQL database, External Secrets support, and
Gateway API routing.

## One key to rule them all

The gateway's management API (`/v0/management` on port 8317) and the
dashboard's `MANAGEMENT_API_KEY` use the same password. The chart injects it
into both workloads as the `MANAGEMENT_PASSWORD` environment variable (the
gateway enables its management routes from this env var alone; no plaintext
key ever lands in the ConfigMap, which the app would rewrite anyway).

The dashboard signs in at `/setup` on first use. The management key lets the
dashboard talk to the gateway; the dashboard's own users are created in the
setup wizard and stored in PostgreSQL.

## Supplying the management key

Three mutually exclusive modes (checked in this order):

1. `managementSecret.existingSecret` (recommended for GitOps) - a Secret you
   manage (sealed secrets, SOPS, Argo CD, Vault agent). Both workloads read
   key `managementSecret.secretKey` from it. When this is set, set
   `managementSecretExternal.enabled=false` so no ExternalSecret is created.
2. `managementSecretExternal.enabled=true` - External Secrets Operator
   reconciles `<release>-management` from your store. Configure the
   backend with `managementSecretExternal.remoteRef` and `store`; create the
   store itself with `storeManifest` or bring your own. Rename the target
   Secret with `managementSecretExternal.secretName` if needed.
3. `managementSecret.value` - inline (dev/test only; it lands in values and
   rendered manifests). The chart writes it into `<release>-management`.
   With none of the three set, the chart generates a random password into
   `<release>-management` and keeps it stable across upgrades.

```sh
# External Secrets with a namespaced SecretStore
helm install proxy ./charts/cliproxyapi \
  --set managementSecretExternal.store=my-store \
  --set managementSecretExternal.remoteRef.key=proxy/cliproxyapi \
  --set managementSecretExternal.remoteRef.property=management-password

# Or with your own Secret (recommended for GitOps)
kubectl create secret generic proxy-mgmt \
  --from-literal=management-password="$(openssl rand -base64 24)"
helm install proxy ./charts/cliproxyapi \
  --set managementSecretExternal.enabled=false \
  --set managementSecret.existingSecret=proxy-mgmt
```

The dashboard needs a JWT signing key of at least 32 characters. Set
`dashboard.jwtSecret.existingSecret` for GitOps, or use a chart-managed key
with an optional `dashboard.jwtSecret.value`.

## OAuth credentials (gateway auth-dir)

CLIProxyAPI stores per-provider OAuth credential JSON files in `auth-dir`
(`/CLIProxyAPI/auths` in this chart) and refreshes tokens there at runtime. The dir
lives on the `<release>-auth` PVC (RWX by default; switch to RWO + one replica
or an emptyDir for ephemeral use).

- No credentials: the gateway runs but cannot serve provider traffic until
  you log in. Enable `config.debug` and use the upstream `--login` flow (for
  example via `kubectl exec ... -- ./CLIProxyAPI --login ...`), then hot
  reload picks the files up without a restart.
- Bring your own files: put them in a Secret (one key per file) and set
  `auth.existingSecret`; an init container imports them into the auth volume
  at pod start.

Never put `api-keys` or provider credentials into `config`; use an `envFrom`
Secret or manage them through the dashboard.

## Gateway API

```yaml
httpRoute:
  enabled: true
  parentRefs:
    - name: public
      namespace: gateway
  hostnames: [api.example.com]
  dashboard:
    enabled: true
    hostnames: [dash.example.com]
```

The gateway route targets `service.ports.http`; the dashboard route targets
the dedicated dashboard Service (`dashboard.service.port`). The gateway
route fails fast at render time when its port is disabled. Expose the LLM
API only to trusted networks: the gateway's
`/v1/*` endpoints authenticate with the `api-keys` you configure, while
`/healthz` is unauthenticated by design.

## Database

The dashboard needs PostgreSQL. By default the bundled
CloudPirates PostgreSQL (`postgresql.enabled=true`) is used and the
dashboard reads the ready-made DSN (key `uri`) straight from the
subchart's own `<release>-postgresql` Secret - no duplicate secret, no
password drift. A wait-for-postgres init container gates the dashboard
until the database accepts connections.

Bring your own database with `postgresql.enabled=false` and
`dashboard.database.dsnSource=compiled` (the chart renders the DSN from
`host/port/username/password/database` into `<release>-db`),
`dsnSource=existing` (reads `dsnKey`, defaulting to `database-url`. Set `host`
too so the init container can wait for the database), or `dsnSource=inline`
(the DSN is injected directly into the container env; no init container).
The dashboard runs its own Prisma migrations at
startup behind a Postgres advisory lock, so no init job is needed.

## Scaling and upgrades

Keep `dashboard.replicaCount=1` (single in-process scheduler and migrator).
Gateway replicas share the auth volume (set `persistence.accessModes` to
`[ReadWriteMany]`) and serve stateless LLM traffic; `service.sessionAffinity:
ClientIP` helps provider-sticky sessions if you run more than one.

## Resource footprint

The dashboard is scheduled with the upstream compose hints in mind (~128 Mi
requests, ~512 Mi limit). Unset `resources` (default `{}`) lets your
limit ranges apply instead.

## External dashboard credentials

For Argo CD, set `dashboard.jwtSecret.existingSecret` to the name of a
Secret containing `jwt-secret`. The chart references that key directly
and omits the generated signing Secret. Preserve the current key when
migrating an existing installation to keep signed sessions valid.

For a CloudNativePG application Secret, set `postgresql.enabled=false` and
configure `dashboard.database` with `dsnSource: existing`, the application
Secret name in `existingSecret`, `dsnKey: uri`, `passwordKey: password`,
the database owner in `username` and the read-write service in `host`.
