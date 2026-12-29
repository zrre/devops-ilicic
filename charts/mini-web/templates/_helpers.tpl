{{- define "mini-web.selectorLabels" -}}
app.kubernetes.io/instance: {{ .Release.Name | quote }}
{{- end }}

{{- define "mini-web.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name | quote }}
{{ include "mini-web.selectorLabels" . }}
{{- end }}

{{/* Retain the 0.2.0 HTTP path unless a custom handler is supplied. */}}
{{- define "mini-web.probe" -}}
{{- $spec := omit .probe "enabled" -}}
{{- $handlers := pick $spec "httpGet" "tcpSocket" "exec" "grpc" -}}
{{- if gt (len $handlers) 1 -}}
  {{- fail "Use one handler per probe" -}}
{{- end -}}
{{- if not $handlers -}}
  {{- $_ := set $spec "httpGet" (dict "path" .path "port" "http") -}}
{{- end -}}
{{- toYaml $spec -}}
{{- end }}
