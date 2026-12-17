# midpoint

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 4.10-alpine](https://img.shields.io/badge/AppVersion-4.10--alpine-informational?style=flat-square)

MidPoint is an open-source identity governance and administration platform.

**Homepage:** <https://evolveum.com/midpoint/>

## Maintainers
This chart is maintained by [cfi2017](https://github.com/cfi2017).

## Source Code

* <https://hub.docker.com/r/evolveum/midpoint>
* <https://github.com/evolveum/midpoint>

## Requirements

Kubernetes: `>=1.24.0-0`

| Repository | Name | Version |
|------------|------|---------|
| oci://registry-1.docker.io/cloudpirates | postgresql(postgres) | 0.11.5 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| autoscaling.enabled | bool | `false` |  |
| autoscaling.maxReplicas | int | `5` |  |
| autoscaling.minReplicas | int | `1` |  |
| autoscaling.targetCPUUtilizationPercentage | int | `80` |  |
| autoscaling.targetMemoryUtilizationPercentage | int | `80` |  |
| externalDatabase.database | string | `"midpoint"` |  |
| externalDatabase.existingSecret | string | `""` |  |
| externalDatabase.existingSecretPasswordKey | string | `"password"` |  |
| externalDatabase.host | string | `""` |  |
| externalDatabase.password | string | `""` |  |
| externalDatabase.port | int | `5432` |  |
| externalDatabase.username | string | `"midpoint"` |  |
| fullnameOverride | string | `""` |  |
| httpRoute.annotations | object | `{}` |  |
| httpRoute.enabled | bool | `false` |  |
| httpRoute.hostnames[0] | string | `"midpoint.example.com"` |  |
| httpRoute.parentRefs[0].name | string | `"my-gateway"` |  |
| httpRoute.parentRefs[0].namespace | string | `"default"` |  |
| httpRoute.sessionPersistence.absoluteTimeout | string | `"48h"` |  |
| httpRoute.sessionPersistence.enabled | bool | `true` |  |
| httpRoute.sessionPersistence.sessionName | string | `"midpoint"` |  |
| httpRoute.sessionPersistence.type | string | `"Cookie"` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"evolveum/midpoint"` |  |
| image.tag | string | `""` |  |
| imagePullSecrets | list | `[]` |  |
| ingress.annotations."nginx.ingress.kubernetes.io/affinity" | string | `"cookie"` |  |
| ingress.annotations."nginx.ingress.kubernetes.io/session-cookie-expires" | string | `"172800"` |  |
| ingress.annotations."nginx.ingress.kubernetes.io/session-cookie-max-age" | string | `"172800"` |  |
| ingress.annotations."nginx.ingress.kubernetes.io/session-cookie-name" | string | `"midpoint"` |  |
| ingress.className | string | `""` |  |
| ingress.enabled | bool | `false` |  |
| ingress.hosts[0].host | string | `"midpoint.example.com"` |  |
| ingress.hosts[0].paths[0].path | string | `"/"` |  |
| ingress.hosts[0].paths[0].pathType | string | `"Prefix"` |  |
| ingress.tls | list | `[]` |  |
| livenessProbe.enabled | bool | `true` |  |
| livenessProbe.failureThreshold | int | `6` |  |
| livenessProbe.httpGet.path | string | `"/midpoint/actuator/health/liveness"` |  |
| livenessProbe.httpGet.port | string | `"http"` |  |
| livenessProbe.initialDelaySeconds | int | `60` |  |
| livenessProbe.periodSeconds | int | `20` |  |
| livenessProbe.successThreshold | int | `1` |  |
| livenessProbe.timeoutSeconds | int | `5` |  |
| midpoint.adminPassword | string | `""` |  |
| midpoint.existingSecret | string | `""` |  |
| midpoint.existingSecretKeys.adminPassword | string | `"admin-password"` |  |
| midpoint.extraEnv | list | `[]` |  |
| midpoint.extraEnvFrom | list | `[]` |  |
| midpoint.extraInitContainers | list | `[]` |  |
| midpoint.extraVolumeMounts | list | `[]` |  |
| midpoint.extraVolumes | list | `[]` |  |
| midpoint.home.persistence.accessMode | string | `"ReadWriteOnce"` |  |
| midpoint.home.persistence.enabled | bool | `true` |  |
| midpoint.home.persistence.size | string | `"128Mi"` |  |
| midpoint.home.persistence.storageClass | string | `""` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| podAnnotations | object | `{}` |  |
| podLabels | object | `{}` |  |
| podSecurityContext.fsGroup | int | `1000` |  |
| postgresql.auth.database | string | `"midpoint"` |  |
| postgresql.auth.existingSecret | string | `""` |  |
| postgresql.auth.password | string | `"changeme"` |  |
| postgresql.auth.secretKeys.adminPasswordKey | string | `""` |  |
| postgresql.auth.username | string | `"midpoint"` |  |
| postgresql.enabled | bool | `true` |  |
| postgresql.primary.persistence.enabled | bool | `true` |  |
| postgresql.primary.persistence.size | string | `"5Gi"` |  |
| readinessProbe.enabled | bool | `true` |  |
| readinessProbe.failureThreshold | int | `3` |  |
| readinessProbe.httpGet.path | string | `"/midpoint/actuator/health/readiness"` |  |
| readinessProbe.httpGet.port | string | `"http"` |  |
| readinessProbe.initialDelaySeconds | int | `60` |  |
| readinessProbe.periodSeconds | int | `10` |  |
| readinessProbe.successThreshold | int | `1` |  |
| readinessProbe.timeoutSeconds | int | `5` |  |
| replicaCount | int | `1` |  |
| resources | object | `{}` |  |
| securityContext | object | `{}` |  |
| service.annotations | object | `{}` |  |
| service.port | int | `8080` |  |
| service.sessionAffinity | string | `"ClientIP"` |  |
| service.sessionAffinityTimeoutSeconds | int | `10800` |  |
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
