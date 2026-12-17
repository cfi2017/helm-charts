{{/*
Return the target port for the dashboard's backend reference. The chart's
single Service exposes both gateway and dashboard ports keyed by service name.
*/}}
{{- define "cliproxyapi.servicePort" -}}
{{- $ports := .ctx.Values.service.ports -}}
{{- $port := index $ports .name -}}
{{- if $port.enabled -}}
{{- $port.port -}}
{{- else -}}
{{- fail (printf "service.ports.%s is disabled but referenced by a template" .name) -}}
{{- end -}}
{{- end -}}
