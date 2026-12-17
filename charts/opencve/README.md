# opencve

![Version: 0.1.2](https://img.shields.io/badge/Version-0.1.2-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 3.0.0](https://img.shields.io/badge/AppVersion-3.0.0-informational?style=flat-square)

OpenCVE is a vulnerability intelligence platform that helps monitor and manage CVEs.

**Homepage:** <https://www.opencve.io/>

## Maintainers
This chart is maintained by [cfi2017](https://github.com/cfi2017).

## Source Code

* <https://github.com/opencve/opencve>
* <https://github.com/apache/airflow>

## Requirements

Kubernetes: `>=1.24.0-0`

| Repository | Name | Version |
|------------|------|---------|
| https://airflow.apache.org | airflow | 1.19.0 |
| oci://registry-1.docker.io/cloudpirates | postgresql(postgres) | 0.11.5 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| airflow.airflowVersion | string | `"2.10.4"` |  |
| airflow.apiServer.enabled | bool | `false` |  |
| airflow.config.api.auth_backends | string | `"airflow.api.auth.backend.basic_auth,airflow.api.auth.backend.session"` |  |
| airflow.config.core.dags_are_paused_at_creation | string | `"true"` |  |
| airflow.config.core.load_examples | string | `"False"` |  |
| airflow.config.logging.logging_level | string | `"INFO"` |  |
| airflow.config.scheduler.enable_health_check | string | `"True"` |  |
| airflow.createUserJob.defaultUser.enabled | bool | `true` |  |
| airflow.createUserJob.defaultUser.password | string | `"airflow"` |  |
| airflow.createUserJob.defaultUser.username | string | `"airflow"` |  |
| airflow.data.metadataConnection.db | string | `"opencve"` |  |
| airflow.data.metadataConnection.host | string | `""` |  |
| airflow.data.metadataConnection.pass | string | `"opencve"` |  |
| airflow.data.metadataConnection.port | int | `5432` |  |
| airflow.data.metadataConnection.protocol | string | `"postgresql"` |  |
| airflow.data.metadataConnection.sslmode | string | `"disable"` |  |
| airflow.data.metadataConnection.user | string | `"opencve"` |  |
| airflow.data.resultBackendConnection.db | string | `"opencve"` |  |
| airflow.data.resultBackendConnection.host | string | `""` |  |
| airflow.data.resultBackendConnection.pass | string | `"opencve"` |  |
| airflow.data.resultBackendConnection.port | int | `5432` |  |
| airflow.data.resultBackendConnection.protocol | string | `"postgresql"` |  |
| airflow.data.resultBackendConnection.sslmode | string | `"disable"` |  |
| airflow.data.resultBackendConnection.user | string | `"opencve"` |  |
| airflow.defaultAirflowRepository | string | `"ghcr.io/cfi2017/opencve-scheduler"` |  |
| airflow.defaultAirflowTag | string | `"3.0.0"` |  |
| airflow.enabled | bool | `true` |  |
| airflow.env[0].name | string | `"SQLALCHEMY_SILENCE_UBER_WARNING"` |  |
| airflow.env[0].value | string | `"1"` |  |
| airflow.executor | string | `"CeleryExecutor"` |  |
| airflow.fernetKey | string | `"ywvTuNQw6bW-UlEyS0ykTqiz9on1cyMlHT7e1Ddo060="` |  |
| airflow.httpRoute.annotations | object | `{}` |  |
| airflow.httpRoute.enabled | bool | `false` |  |
| airflow.httpRoute.hostnames[0] | string | `"airflow.opencve.example.com"` |  |
| airflow.httpRoute.parentRefs[0].name | string | `"my-gateway"` |  |
| airflow.httpRoute.parentRefs[0].namespace | string | `"default"` |  |
| airflow.httpRoute.rules[0].matches[0].path.type | string | `"PathPrefix"` |  |
| airflow.httpRoute.rules[0].matches[0].path.value | string | `"/"` |  |
| airflow.postgresql.enabled | bool | `false` |  |
| airflow.redis.enabled | bool | `true` |  |
| airflow.redis.persistence.enabled | bool | `true` |  |
| airflow.redis.persistence.size | string | `"5Gi"` |  |
| airflow.triggerer.enabled | bool | `false` |  |
| airflow.volumeMounts[0].mountPath | string | `"/home/airflow/repositories"` |  |
| airflow.volumeMounts[0].name | string | `"repositories"` |  |
| airflow.volumes[0].name | string | `"repositories"` |  |
| airflow.volumes[0].persistentVolumeClaim.claimName | string | `"{{- if contains \"opencve\" .Release.Name }}{{ .Release.Name }}{{ else }}{{ printf \"%s-opencve\" .Release.Name }}{{ end }}-repositories"` |  |
| airflow.webserver.enabled | bool | `true` |  |
| database.existingSecret | string | `""` |  |
| database.existingSecretKeys.opencveDatabaseUrl | string | `"opencve-database-url"` |  |
| externalDatabase.database | string | `"opencve"` |  |
| externalDatabase.host | string | `""` |  |
| externalDatabase.password | string | `""` |  |
| externalDatabase.port | int | `5432` |  |
| externalDatabase.username | string | `"opencve"` |  |
| fullnameOverride | string | `""` |  |
| imagePullSecrets | list | `[]` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| opencve.baseUrl | string | `"https://app.opencve.io"` |  |
| opencve.existingSecret | string | `""` |  |
| opencve.existingSecretKeys.secretKey | string | `"opencve-secret-key"` |  |
| opencve.extraEnv | list | `[]` |  |
| opencve.extraEnvFrom | list | `[]` |  |
| opencve.gunicorn.args | string | `"--workers 2 --access-logfile '-'"` |  |
| opencve.repositories.mountPath | string | `"/app/repositories"` |  |
| opencve.repositories.persistence.accessMode | string | `"ReadWriteOnce"` |  |
| opencve.repositories.persistence.enabled | bool | `true` |  |
| opencve.repositories.persistence.existingClaim | string | `""` |  |
| opencve.repositories.persistence.size | string | `"20Gi"` |  |
| opencve.repositories.persistence.storageClass | string | `""` |  |
| opencve.secretKey | string | `"django-insecure-8mjeblz2*z@_n&zn^xpo)(id8f90%@elj#t5dg)59hd69(553a"` |  |
| podAnnotations | object | `{}` |  |
| podLabels | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| postgresql.auth.database | string | `"opencve"` |  |
| postgresql.auth.existingSecret | string | `""` |  |
| postgresql.auth.password | string | `"opencve"` |  |
| postgresql.auth.secretKeys.passwordKey | string | `"postgres-password"` |  |
| postgresql.auth.username | string | `"opencve"` |  |
| postgresql.enabled | bool | `true` |  |
| postgresql.initdb.scripts."install-extensions.sh" | string | `"#!/usr/bin/env bash\npsql -U \"$POSTGRES_USER\" --dbname=\"$POSTGRES_DB\" <<-'EOSQL'\n  CREATE EXTENSION IF NOT EXISTS pg_trgm;\n  CREATE EXTENSION IF NOT EXISTS \"uuid-ossp\";\nEOSQL\n"` |  |
| postgresql.persistence.enabled | bool | `true` |  |
| postgresql.persistence.size | string | `"10Gi"` |  |
| securityContext | object | `{}` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |
| web.autoscaling.enabled | bool | `false` |  |
| web.autoscaling.maxReplicas | int | `10` |  |
| web.autoscaling.minReplicas | int | `1` |  |
| web.autoscaling.targetCPUUtilizationPercentage | int | `80` |  |
| web.autoscaling.targetMemoryUtilizationPercentage | int | `80` |  |
| web.extraEnv | list | `[]` |  |
| web.extraEnvFrom | list | `[]` |  |
| web.extraVolumeMounts | list | `[]` |  |
| web.extraVolumes | list | `[]` |  |
| web.httpRoute.annotations | object | `{}` |  |
| web.httpRoute.enabled | bool | `false` |  |
| web.httpRoute.hostnames[0] | string | `"opencve.example.com"` |  |
| web.httpRoute.parentRefs[0].name | string | `"my-gateway"` |  |
| web.httpRoute.parentRefs[0].namespace | string | `"default"` |  |
| web.httpRoute.rules[0].matches[0].path.type | string | `"PathPrefix"` |  |
| web.httpRoute.rules[0].matches[0].path.value | string | `"/"` |  |
| web.image.pullPolicy | string | `"IfNotPresent"` |  |
| web.image.repository | string | `"ghcr.io/cfi2017/opencve-web"` |  |
| web.image.tag | string | `""` |  |
| web.ingress.annotations | object | `{}` |  |
| web.ingress.className | string | `""` |  |
| web.ingress.enabled | bool | `false` |  |
| web.ingress.hosts[0].host | string | `"opencve.example.com"` |  |
| web.ingress.hosts[0].paths[0].path | string | `"/"` |  |
| web.ingress.hosts[0].paths[0].pathType | string | `"Prefix"` |  |
| web.ingress.tls | list | `[]` |  |
| web.init.enabled | bool | `true` |  |
| web.init.extraVolumeMounts | list | `[]` |  |
| web.livenessProbe.enabled | bool | `true` |  |
| web.livenessProbe.failureThreshold | int | `6` |  |
| web.livenessProbe.httpGet.path | string | `"/"` |  |
| web.livenessProbe.httpGet.port | string | `"http"` |  |
| web.livenessProbe.initialDelaySeconds | int | `30` |  |
| web.livenessProbe.periodSeconds | int | `10` |  |
| web.livenessProbe.successThreshold | int | `1` |  |
| web.livenessProbe.timeoutSeconds | int | `5` |  |
| web.nginx.image.pullPolicy | string | `"IfNotPresent"` |  |
| web.nginx.image.repository | string | `"nginx"` |  |
| web.nginx.image.tag | string | `"trixie"` |  |
| web.nginx.port | int | `8080` |  |
| web.podAnnotations | object | `{}` |  |
| web.podLabels | object | `{}` |  |
| web.port | int | `8000` |  |
| web.readinessProbe.enabled | bool | `true` |  |
| web.readinessProbe.failureThreshold | int | `3` |  |
| web.readinessProbe.httpGet.path | string | `"/"` |  |
| web.readinessProbe.httpGet.port | string | `"http"` |  |
| web.readinessProbe.initialDelaySeconds | int | `15` |  |
| web.readinessProbe.periodSeconds | int | `5` |  |
| web.readinessProbe.successThreshold | int | `1` |  |
| web.readinessProbe.timeoutSeconds | int | `3` |  |
| web.replicaCount | int | `1` |  |
| web.resources | object | `{}` |  |
| web.service.annotations | object | `{}` |  |
| web.service.port | int | `80` |  |
| web.service.targetPort | int | `8080` |  |
| web.service.type | string | `"ClusterIP"` |  |

## License

This Helm chart is free software: you can redistribute it and/or modify it under the terms
of the GNU Affero General Public License as published by the Free Software Foundation,
version 3 of the License.

----------------------------------------------
Autogenerated from chart metadata using [helm-docs](https://github.com/norwoodj/helm-docs/)
