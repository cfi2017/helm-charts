# cliproxyapi

![Version: 0.1.1](https://img.shields.io/badge/Version-0.1.1-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v8.0.1](https://img.shields.io/badge/AppVersion-v8.0.1-informational?style=flat-square)

OpenAI-compatible LLM gateway (CLIProxyAPI) with OAuth credential management, its management dashboard, and a bundled PostgreSQL database.

**Homepage:** <https://cliproxyapi.com>

## Maintainers
This chart is maintained by [cfi2017](https://github.com/cfi2017).

## Source Code

* <https://github.com/sumce/CLIProxyAPI>
* <https://github.com/itsmylife44/cliproxyapi-dashboard>

## Requirements

Kubernetes: `>=1.26.0-0`

| Repository | Name | Version |
|------------|------|---------|
| oci://registry-1.docker.io/cloudpirates | postgresql(postgres) | 0.11.5 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| auth | object | `{"existingSecret":""}` | Existing Secret with pre-obtained OAuth credential files. Each secret key must be the exact credential file name (e.g. `google-xxx-account@gmail.com.json`); files are copied into the auth volume at pod start by the auth-import init container. |
| clusterDomain | string | `"cluster.local"` | Cluster domain used for in-cluster service URLs. |
| config | string | `"port: 8317\nauth-dir: /CLIProxyAPI/auths\nremote-management:\n  allow-remote: true\n"` | Raw CLIProxyAPI config. Do not put passwords in this ConfigMap; the management password is injected from a Secret (see managementSecret). |
| dashboard.affinity | object | `{}` |  |
| dashboard.apiUrl | string | `""` | Public URL of the CLIProxyAPI OpenAI-compatible API embedded in generated client configs (the LLM traffic always hits the gateway directly). |
| dashboard.dashboardUrl | string | `""` | Public URL of the dashboard UI used in generated client configs. |
| dashboard.database | object | `{"database":"cliproxyapi","dsnKey":"database-url","dsnSource":"bundled","existingSecret":"","host":"","password":"","passwordKey":"postgres-password","port":5432,"url":"","username":"cliproxyapi"}` | External PostgreSQL for the dashboard (use when postgresql.enabled=false or when the credentials live in your own Secret). |
| dashboard.database.database | string | `"cliproxyapi"` | Postgres database name; only used with dsnSource=compiled. |
| dashboard.database.dsnKey | string | `"database-url"` | DSN key for dsnSource=existing. Use uri for a CloudNativePG application Secret. |
| dashboard.database.dsnSource | string | `"bundled"` | How the dashboard gets its DSN: `bundled` (default): read it from the bundled PostgreSQL subchart own   Secret (key `uri`) - no duplicate secret, no password drift. `compiled`: chart builds the DSN from host/port/username/password/   database below into a chart-managed Secret. `existing`: read the DSN from `dsnKey` of `existingSecret`   below; also set `host` so the init container can wait for it. `inline`: inject `url` below directly into the container env. |
| dashboard.database.existingSecret | string | `""` | Existing Secret with a DSN and password (dsnSource=existing). |
| dashboard.database.host | string | `""` | Postgres host for the wait-for-postgres init container and the compiled DSN (used with dsnSource=compiled and dsnSource=existing). |
| dashboard.database.password | string | `""` | Postgres password; only used with dsnSource=compiled. |
| dashboard.database.passwordKey | string | `"postgres-password"` | Secret key holding the Postgres password for the wait-for-postgres init container (bundled reads the subchart Secret, compiled reads the chart-managed one; with dsnSource=existing this key must exist in existingSecret). |
| dashboard.database.port | int | `5432` | Postgres port; only used with dsnSource=compiled. |
| dashboard.database.url | string | `""` | Full DSN (dsnSource=inline). Avoid in values files; prefer existing. |
| dashboard.database.username | string | `"cliproxyapi"` | Postgres username; only used with dsnSource=compiled. |
| dashboard.enabled | bool | `true` | Deploy the cliproxyapi-dashboard management UI. |
| dashboard.envFrom | list | `[]` | Extra envFrom references for the dashboard container. |
| dashboard.extraEnv | list | `[]` | Extra environment variables for the dashboard container. |
| dashboard.extraInitContainers | list | `[]` | Extra initContainers for the dashboard pod. |
| dashboard.extraVolumeMounts | list | `[]` | Extra volume mounts for the dashboard container. |
| dashboard.extraVolumes | list | `[]` | Extra volumes for the dashboard pod. |
| dashboard.image.pullPolicy | string | `"IfNotPresent"` |  |
| dashboard.image.repository | string | `"ghcr.io/itsmylife44/cliproxyapi-dashboard/dashboard"` |  |
| dashboard.image.tag | string | `"0.1.95"` |  |
| dashboard.jwtSecret | object | `{"existingSecret":"","value":""}` | Dashboard JWT signing key. Helm generates a key if both settings are empty. |
| dashboard.jwtSecret.existingSecret | string | `""` | Use the jwt-secret key in this Secret and skip chart-managed JWT creation. Takes precedence over value. |
| dashboard.logLevel | string | `"info"` | Log level of the dashboard (pino: fatal/error/warn/info/debug/trace). |
| dashboard.nodeSelector | object | `{}` |  |
| dashboard.persistence.accessModes[0] | string | `"ReadWriteOnce"` |  |
| dashboard.persistence.enabled | bool | `true` | Backups volume for the dashboard (database dumps at /app/backups). |
| dashboard.persistence.existingClaim | string | `""` |  |
| dashboard.persistence.size | string | `"1Gi"` |  |
| dashboard.persistence.storageClass | string | `nil` |  |
| dashboard.replicaCount | int | `1` |  |
| dashboard.resources | object | `{}` |  |
| dashboard.service.port | int | `3000` | Service port of the dashboard; HTTPRoute and NOTES reference it. |
| dashboard.service.sessionAffinity | string | `""` | Service session affinity for the dashboard. Empty (default) means no affinity. |
| dashboard.service.targetPort | int | `3000` |  |
| dashboard.service.type | string | `"ClusterIP"` | Service type of the dashboard. |
| dashboard.serviceAccount.annotations | object | `{}` |  |
| dashboard.serviceAccount.automountServiceAccountToken | bool | `false` |  |
| dashboard.serviceAccount.create | bool | `true` | Create a dedicated ServiceAccount for the dashboard pods. |
| dashboard.serviceAccount.name | string | `""` |  |
| dashboard.timezone | string | `"UTC"` | Timezone passed to the dashboard container. |
| dashboard.tolerations | list | `[]` |  |
| dashboard.updateStrategy | object | `{}` |  |
| envFrom | list | `[]` | Extra envFrom references for the gateway container. |
| extraArgs | list | `[]` | Extra CLI flags passed to the CLIProxyAPI process. |
| extraContainers | list | `[]` | Extra containers for the gateway pod (e.g. exporters). |
| extraEnv | list | `[]` | Extra environment variables for the gateway container. |
| extraInitContainers | list | `[]` | Extra initContainers for the gateway pod. |
| extraObjects | list | `[]` | Extra objects to deploy with the release (e.g. additional HTTPRoutes, NetworkPolicies). Each item is a manifest object; its fields may use Helm templates (rendered with tpl against the root context). |
| extraVolumeMounts | list | `[]` | Extra volume mounts for the gateway container. |
| extraVolumes | list | `[]` | Extra volumes for the gateway pod. |
| fullnameOverride | string | `""` |  |
| httpRoute.dashboard.enabled | bool | `false` | Route the dashboard UI on the same Gateway (typically /app subpath or a separate hostname). |
| httpRoute.dashboard.hostnames | list | `[]` |  |
| httpRoute.dashboard.parentRefs | list | `[]` |  |
| httpRoute.enabled | bool | `false` |  |
| httpRoute.extraRules | list | `[]` | Extra HTTPRoute rules appended after the default routes. |
| httpRoute.hostnames | list | `[]` | HTTPRoute hostnames. |
| httpRoute.parentRefs | list | `[]` | HTTPRoute parentRefs (Gateway). |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"eceasy/cli-proxy-api"` |  |
| image.tag | string | `"v8.0.1"` |  |
| imagePullSecrets | list | `[]` |  |
| initContainer.image.pullPolicy | string | `"IfNotPresent"` |  |
| initContainer.image.repository | string | `"postgres"` |  |
| initContainer.image.tag | string | `"18-alpine"` |  |
| initContainer.resources | object | `{}` |  |
| managementSecret | object | `{"existingSecret":"","secretKey":"management-password","value":""}` | Reference an existing Secret holding the shared management password (recommended for GitOps; skips the ExternalSecret below). |
| managementSecret.secretKey | string | `"management-password"` | Key holding the management password in the referenced Secret. |
| managementSecret.value | string | `""` | Fallback (NOT recommended for production): inline password rendered into a chart-managed Secret. Generate via `openssl rand -base64 24`. |
| managementSecretExternal | object | `{"deletionPolicy":"Retain","enabled":false,"kind":"SecretStore","refreshInterval":"1h","remoteRef":{"key":"proxy/cliproxyapi","property":"management-password"},"secretName":"","store":"my-store","storeManifest":{"cluster":false,"create":false,"spec":{}}}` | External Secrets Operator: reconcile the management password Secret from a SecretStore / ClusterSecretStore backend. Requires ESO with the external-secrets.io/v1beta1 CRDs installed. When disabled, the chart generates the management password locally unless `managementSecret.existingSecret` is set. |
| managementSecretExternal.deletionPolicy | string | `"Retain"` | Deletion policy of the generated Secret. |
| managementSecretExternal.kind | string | `"SecretStore"` | SecretStore kind (`SecretStore` or `ClusterSecretStore`). |
| managementSecretExternal.refreshInterval | string | `"1h"` | RefreshInterval of the ExternalSecret. |
| managementSecretExternal.secretName | string | `""` | Optional name for the generated Secret; defaults to a chart-managed name. |
| managementSecretExternal.store | string | `"my-store"` | Name of the (Cluster)SecretStore to read from. |
| managementSecretExternal.storeManifest | object | `{"cluster":false,"create":false,"spec":{}}` | Create a (Cluster)SecretStore manifest from storeManifest.spec. |
| managementSecretExternal.storeManifest.cluster | bool | `false` | Create a cluster-scoped ClusterSecretStore instead of SecretStore. |
| managementSecretExternal.storeManifest.spec | object | `{}` | Spec of the store resource (provider, controller, retrySettings). |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| persistence.accessModes[0] | string | `"ReadWriteOnce"` |  |
| persistence.enabled | bool | `true` | Store OAuth credentials and cooldown state on a persistent volume. The gateway mounts a single shared claim; keep replicas at 1 unless the volume supports multi-writer access. |
| persistence.existingClaim | string | `""` | Use an existing PersistentVolumeClaim instead of creating one. |
| persistence.size | string | `"1Gi"` |  |
| persistence.storageClass | string | `nil` |  |
| postgresql.auth.database | string | `"cliproxyapi"` |  |
| postgresql.auth.existingSecret | string | `""` | Reference an existing Secret holding the Postgres passwords (key `postgres-password`, the subchart's passwordKey). When set, the chart-managed DSN reads its password from that Secret's `password` key; see dashboard.database.dsnSource. |
| postgresql.auth.username | string | `"cliproxyapi"` |  |
| postgresql.config | object | `{"postgresqlEffectiveCacheSize":"384MB","postgresqlMaxConnections":100,"postgresqlSharedBuffers":"128MB"}` | PostgreSQL settings applied to the bundled subchart. |
| postgresql.enabled | bool | `true` | Deploy the bundled CloudPirates PostgreSQL for the dashboard. |
| postgresql.fullnameOverride | string | `""` |  |
| postgresql.image.tag | string | `"18.7@sha256:7b85bf2b98fb1381966cd4ac59b82ac3a23280a76550c77be7e446a20a816394"` | Pin the bundled PostgreSQL image by digest. |
| postgresql.metrics.enabled | bool | `false` |  |
| postgresql.metrics.serviceMonitor.enabled | bool | `false` |  |
| postgresql.nameOverride | string | `""` |  |
| postgresql.persistence.size | string | `"8Gi"` |  |
| postgresql.resources | object | `{}` |  |
| postgresql.service.port | int | `5432` | Port of the bundled PostgreSQL Service; used for the compiled DSN. |
| replicas | int | `1` |  |
| resources | object | `{}` |  |
| service.ports | object | `{"http":{"enabled":true,"port":8317,"targetPort":8317}}` | Map keyed by port name so single ports can be overridden or disabled with --set service.ports.<name>.enabled=false. |
| service.sessionAffinity | string | `""` | Service session affinity for the gateway. Empty (default) means no affinity; set ClientIP to keep provider-sticky sessions on one pod. |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.automountServiceAccountToken | bool | `false` |  |
| serviceAccount.create | bool | `true` | Create a dedicated ServiceAccount for the gateway pods. |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |
| updateStrategy | object | `{}` |  |

## License

This Helm chart is free software: you can redistribute it and/or modify it under the terms
of the GNU Affero General Public License as published by the Free Software Foundation,
version 3 of the License.

----------------------------------------------
Autogenerated from chart metadata using [helm-docs](https://github.com/norwoodj/helm-docs/)
