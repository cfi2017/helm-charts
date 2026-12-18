{{/* Expand the name of the chart. */}}
{{- define "cliproxyapi.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/* Fullname, used for most resources. */}}
{{- define "cliproxyapi.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := include "cliproxyapi.name" . -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/* Selector labels shared by all workloads. */}}
{{- define "cliproxyapi.selectorLabels" -}}
app.kubernetes.io/name: {{ include "cliproxyapi.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{/* Common labels. */}}
{{- define "cliproxyapi.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | quote }}
{{ include "cliproxyapi.selectorLabels" . }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{/* Name of the Secret holding the shared management password. */}}
{{- define "cliproxyapi.managementSecretName" -}}
{{- default (printf "%s-management" (include "cliproxyapi.fullname" .)) (or .Values.managementSecretExternal.secretName .Values.managementSecret.existingSecret) -}}
{{- end -}}

{{/* Name of the Secret holding the dashboard JWT signing key. */}}
{{- define "cliproxyapi.dashboardSecretName" -}}
{{- default (printf "%s-dashboard" (include "cliproxyapi.fullname" .)) .Values.dashboard.jwtSecret.existingSecret -}}
{{- end -}}

{{/* Management base URL of the gateway as seen from inside the cluster. */}}
{{- define "cliproxyapi.managementUrl" -}}
{{- printf "http://%s.%s.svc.%s:%d/v0/management" (include "cliproxyapi.fullname" .) .Release.Namespace .Values.clusterDomain (int .Values.service.ports.http.port) -}}
{{- end -}}

{{/* Name of the backing SecretStore or ClusterSecretStore. */}}
{{- define "cliproxyapi.secretStoreName" -}}
{{- printf "%s-store" (include "cliproxyapi.fullname" .) -}}
{{- end -}}

{{/* Name of the Secret holding the Postgres passwords and the dashboard DATABASE_URL. */}}
{{- define "cliproxyapi.pgSecret" -}}
{{- if .Values.postgresql.fullnameOverride -}}
{{- .Values.postgresql.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default "postgresql" .Values.postgresql.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/* Name of the Secret holding the dashboard DATABASE_URL; empty string when
the DSN is injected inline (dashboard.database.dsnSource=inline). */}}
{{- define "cliproxyapi.dbSecretName" -}}
{{- if eq .Values.dashboard.database.dsnSource "inline" -}}
{{- "" -}}
{{- else if eq .Values.dashboard.database.dsnSource "existing" -}}
{{- required "dashboard.database.existingSecret is required with dsnSource=existing" .Values.dashboard.database.existingSecret -}}
{{- else -}}
{{- include "cliproxyapi.pgSecret" . -}}
{{- end -}}
{{- end -}}

{{/* Name of the bundled PostgreSQL service. */}}
{{- define "cliproxyapi.pgHost" -}}
{{- include "cliproxyapi.pgSecret" . -}}
{{- end -}}

{{/* Service account for the gateway pods. */}}
{{- define "cliproxyapi.serviceAccountName" -}}
{{- if .Values.serviceAccount.create -}}
{{- default (include "cliproxyapi.fullname" .) .Values.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.serviceAccount.name -}}
{{- end -}}
{{- end -}}

{{/* Service account for the dashboard pods. */}}
{{- define "cliproxyapi.dashboardServiceAccountName" -}}
{{- if .Values.dashboard.serviceAccount.create -}}
{{- default (printf "%s-dashboard" (include "cliproxyapi.fullname" .)) .Values.dashboard.serviceAccount.name -}}
{{- else -}}
{{- default "default" .Values.dashboard.serviceAccount.name -}}
{{- end -}}
{{- end -}}

{{/* Labels for the dashboard's own resources. */}}
{{- define "cliproxyapi.dashboardLabels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | quote }}
{{ include "cliproxyapi.selectorLabels" . }}
app.kubernetes.io/component: dashboard
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{/* Selector labels for the dashboard. */}}
{{- define "cliproxyapi.dashboardSelectorLabels" -}}
app.kubernetes.io/name: {{ include "cliproxyapi.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: dashboard
{{- end -}}
