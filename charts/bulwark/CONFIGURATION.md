# Bulwark webmail

A self-hosted webmail, calendar, contacts, and files client for the Stalwart
mail server.

By default the chart generates a session secret and reuses it on upgrades via
Helm lookup. For GitOps rendering or a secret managed outside Helm, use an
existing Secret (recommended) as follows. All replicas must share one
`SESSION_SECRET`.

Create a stable session secret before installation (do not commit it):

```sh
kubectl create secret generic bulwark-session \
  --from-literal=SESSION_SECRET="$(openssl rand -base64 32)"
helm install bulwark ./charts/bulwark --set session.existingSecret=bulwark-session
```

Point the client at Stalwart by supplying `JMAP_SERVER_URL` through `envFrom`:

```sh
kubectl create secret generic bulwark-config \
  --from-literal=JMAP_SERVER_URL=https://mail.example.com
helm upgrade bulwark ./charts/bulwark --set envFrom[0].secretRef.name=bulwark-config
```

The image listens on port 3000 and stores all state under `/app/data`
(admin config, encrypted settings, plugin secrets). One replica with a small
PVC is the default; the app has no database. For more replicas provision a
Redis-protocol store (Valkey, Redis >= 5, KeyDB, Dragonfly; not Redis
Cluster) with `maxmemory-policy noeviction` and persistence, then pass its
URL:

```yaml
envFrom:
  - secretRef:
      name: bulwark-config
# bulwark-config also contains:
#   REDIS_URL=redis://:password@valkey:6379/0
replicaCount: 3
```

Optional bootstrap and integrations are env-driven: `ADMIN_PASSWORD` (first
run only, remove afterward), `OAUTH_*` for OIDC single sign-on,
`METRICS_TOKEN` to expose Prometheus metrics, `OTEL_EXPORTER_OTLP_ENDPOINT`
for traces. The container already runs non-root with a read-only app
directory; secrets can also be provided as `_FILE` environment variables
(for example `SESSION_SECRET_FILE`). See
https://bulwarkmail.org/docs/getting-started/configuration/environment-reference
for the full list.

Enable `httpRoute.enabled`, configure `parentRefs` and `hostnames`, and
provide a Gateway with TLS termination. Gateway API CRDs and a controller
must already be installed.
