# getoutline

![Version: 1.2.0](https://img.shields.io/badge/Version-1.2.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 1.0.1](https://img.shields.io/badge/AppVersion-1.0.1-informational?style=flat-square)

The fastest knowledge base for growing teams. Beautiful, realtime collaborative, feature packed, and markdown compatible.

**Homepage:** <https://www.getoutline.com/>

## Maintainers
This chart is maintained by [cfi2017](https://github.com/cfi2017).

## Source Code

* <https://hub.docker.com/r/outlinewiki/outline>
* <https://github.com/outline/outline>

## Requirements

Kubernetes: `>=1.24.0-0`

| Repository | Name | Version |
|------------|------|---------|
| oci://registry-1.docker.io/cloudpirates | postgresql(postgres) | 0.11.5 |
| oci://registry-1.docker.io/cloudpirates | redis | 0.13.4 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| autoscaling.enabled | bool | `false` |  |
| autoscaling.maxReplicas | int | `10` |  |
| autoscaling.minReplicas | int | `1` |  |
| autoscaling.targetCPUUtilizationPercentage | int | `80` |  |
| autoscaling.targetMemoryUtilizationPercentage | int | `80` |  |
| externalDatabase.database | string | `"outline"` |  |
| externalDatabase.existingSecret | string | `""` |  |
| externalDatabase.existingSecretPasswordKey | string | `"password"` |  |
| externalDatabase.host | string | `""` |  |
| externalDatabase.password | string | `""` |  |
| externalDatabase.port | int | `5432` |  |
| externalDatabase.username | string | `"outline"` |  |
| externalRedis.existingSecret | string | `""` |  |
| externalRedis.existingSecretPasswordKey | string | `"password"` |  |
| externalRedis.host | string | `""` |  |
| externalRedis.password | string | `""` |  |
| externalRedis.port | int | `6379` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"outlinewiki/outline"` |  |
| image.tag | string | `""` |  |
| imagePullSecrets | list | `[]` |  |
| ingress.annotations | object | `{}` |  |
| ingress.className | string | `""` |  |
| ingress.enabled | bool | `false` |  |
| ingress.hosts[0].host | string | `"outline.example.com"` |  |
| ingress.hosts[0].paths[0].path | string | `"/"` |  |
| ingress.hosts[0].paths[0].pathType | string | `"Prefix"` |  |
| ingress.tls | list | `[]` |  |
| livenessProbe.enabled | bool | `true` |  |
| livenessProbe.failureThreshold | int | `6` |  |
| livenessProbe.httpGet.path | string | `"/_health"` |  |
| livenessProbe.httpGet.port | string | `"http"` |  |
| livenessProbe.initialDelaySeconds | int | `30` |  |
| livenessProbe.periodSeconds | int | `10` |  |
| livenessProbe.successThreshold | int | `1` |  |
| livenessProbe.timeoutSeconds | int | `5` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| outline.azure.clientId | string | `""` |  |
| outline.azure.clientSecret | string | `""` |  |
| outline.azure.enabled | bool | `false` |  |
| outline.azure.existingSecret | string | `""` |  |
| outline.azure.existingSecretKeys.clientId | string | `"azure-client-id"` |  |
| outline.azure.existingSecretKeys.clientSecret | string | `"azure-client-secret"` |  |
| outline.azure.resourceAppId | string | `""` |  |
| outline.collaboration.maxImportSize | int | `5242880` |  |
| outline.database.existingSecret | string | `""` |  |
| outline.database.existingSecretKey | string | `"database-url"` |  |
| outline.debug | bool | `false` |  |
| outline.defaultLanguage | string | `"en_US"` |  |
| outline.existingSecret | string | `""` |  |
| outline.existingSecretKeys.secretKey | string | `"secret-key"` |  |
| outline.existingSecretKeys.utilsSecret | string | `"utils-secret"` |  |
| outline.extraEnv | list | `[]` |  |
| outline.extraEnvFrom | list | `[]` |  |
| outline.extraVolumeMounts | list | `[]` |  |
| outline.extraVolumes | list | `[]` |  |
| outline.forceHttps | bool | `true` |  |
| outline.google.clientId | string | `""` |  |
| outline.google.clientSecret | string | `""` |  |
| outline.google.enabled | bool | `false` |  |
| outline.google.existingSecret | string | `""` |  |
| outline.google.existingSecretKeys.clientId | string | `"google-client-id"` |  |
| outline.google.existingSecretKeys.clientSecret | string | `"google-client-secret"` |  |
| outline.oidc.authUri | string | `""` |  |
| outline.oidc.clientId | string | `""` |  |
| outline.oidc.clientSecret | string | `""` |  |
| outline.oidc.displayName | string | `"OpenID Connect"` |  |
| outline.oidc.enabled | bool | `false` |  |
| outline.oidc.existingSecret | string | `""` |  |
| outline.oidc.existingSecretKeys.clientId | string | `"oidc-client-id"` |  |
| outline.oidc.existingSecretKeys.clientSecret | string | `"oidc-client-secret"` |  |
| outline.oidc.issuerUri | string | `""` |  |
| outline.oidc.scopes | string | `"openid profile email"` |  |
| outline.oidc.tokenUri | string | `""` |  |
| outline.oidc.userInfoUri | string | `""` |  |
| outline.oidc.usernameClaim | string | `"preferred_username"` |  |
| outline.port | int | `3000` |  |
| outline.rateLimiter.durationWindow | int | `60` |  |
| outline.rateLimiter.enabled | bool | `true` |  |
| outline.rateLimiter.requests | int | `1000` |  |
| outline.secretKey | string | `""` |  |
| outline.slack.clientId | string | `""` |  |
| outline.slack.clientSecret | string | `""` |  |
| outline.slack.enabled | bool | `false` |  |
| outline.slack.existingSecret | string | `""` |  |
| outline.slack.existingSecretKeys.clientId | string | `"slack-client-id"` |  |
| outline.slack.existingSecretKeys.clientSecret | string | `"slack-client-secret"` |  |
| outline.smtp.enabled | bool | `false` |  |
| outline.smtp.existingSecret | string | `""` |  |
| outline.smtp.existingSecretKeys.password | string | `"smtp-password"` |  |
| outline.smtp.existingSecretKeys.username | string | `"smtp-username"` |  |
| outline.smtp.fromEmail | string | `""` |  |
| outline.smtp.host | string | `""` |  |
| outline.smtp.password | string | `""` |  |
| outline.smtp.port | int | `587` |  |
| outline.smtp.replyEmail | string | `""` |  |
| outline.smtp.secure | bool | `true` |  |
| outline.smtp.tlsCiphers | string | `""` |  |
| outline.smtp.username | string | `""` |  |
| outline.storage.backend | string | `"local"` |  |
| outline.storage.importMaxSize | int | `262144000` |  |
| outline.storage.persistence.accessMode | string | `"ReadWriteOnce"` |  |
| outline.storage.persistence.enabled | bool | `true` |  |
| outline.storage.persistence.size | string | `"10Gi"` |  |
| outline.storage.persistence.storageClass | string | `""` |  |
| outline.storage.uploadMaxSize | int | `262144000` |  |
| outline.url | string | `""` |  |
| outline.utilsSecret | string | `""` |  |
| podAnnotations | object | `{}` |  |
| podLabels | object | `{}` |  |
| podSecurityContext.fsGroup | int | `1001` |  |
| podSecurityContext.runAsNonRoot | bool | `true` |  |
| podSecurityContext.runAsUser | int | `1001` |  |
| postgresql.auth.database | string | `"outline"` |  |
| postgresql.auth.existingSecret | string | `""` |  |
| postgresql.auth.password | string | `"changeme"` |  |
| postgresql.auth.secretKeys.adminPasswordKey | string | `""` |  |
| postgresql.auth.username | string | `"outline"` |  |
| postgresql.enabled | bool | `true` |  |
| postgresql.primary.persistence.enabled | bool | `true` |  |
| postgresql.primary.persistence.size | string | `"8Gi"` |  |
| readinessProbe.enabled | bool | `true` |  |
| readinessProbe.failureThreshold | int | `3` |  |
| readinessProbe.httpGet.path | string | `"/_health"` |  |
| readinessProbe.httpGet.port | string | `"http"` |  |
| readinessProbe.initialDelaySeconds | int | `15` |  |
| readinessProbe.periodSeconds | int | `5` |  |
| readinessProbe.successThreshold | int | `1` |  |
| readinessProbe.timeoutSeconds | int | `3` |  |
| redis.auth.enabled | bool | `false` |  |
| redis.auth.existingSecret | string | `""` |  |
| redis.auth.existingSecretPasswordKey | string | `""` |  |
| redis.enabled | bool | `true` |  |
| redis.master.persistence.enabled | bool | `true` |  |
| redis.master.persistence.size | string | `"1Gi"` |  |
| replicaCount | int | `1` |  |
| resources | object | `{}` |  |
| securityContext.allowPrivilegeEscalation | bool | `false` |  |
| securityContext.capabilities.drop[0] | string | `"ALL"` |  |
| securityContext.readOnlyRootFilesystem | bool | `true` |  |
| service.annotations | object | `{}` |  |
| service.port | int | `80` |  |
| service.targetPort | int | `3000` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |

## License

This Helm chart is free software: you can redistribute it and/or modify it under the terms
of the GNU Affero General Public License as published by the Free Software Foundation,
version 3 of the License.

----------------------------------------------
Autogenerated from chart metadata using [helm-docs](https://github.com/norwoodj/helm-docs/)
