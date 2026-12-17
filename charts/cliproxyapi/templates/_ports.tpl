{{/*
Return the target port for a gateway backend reference. Reads
service.ports.<name> and fails fast when that port is disabled.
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
