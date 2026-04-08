{{/*
Expand the name of the chart.
*/}}
{{- define "taiga.fullname" -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "taiga.name" -}}
{{- $context := .context -}}
{{- $component := .component -}}
{{- printf "%s-%s" $context.Release.Name $component | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "taiga.labels" -}}
{{- $context := .context -}}
{{- $component := .component -}}
app.kubernetes.io/name: {{ include "taiga.name" (dict "context" $context "component" $component) }}
app.kubernetes.io/instance: {{ $context.Release.Name }}
app.kubernetes.io/version: {{ $context.Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ $context.Release.Service }}
app.kubernetes.io/component: {{ $component }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "taiga.selectorLabels" -}}
{{- $context := .context -}}
{{- $component := .component -}}
app.kubernetes.io/name: {{ include "taiga.name" (dict "context" $context "component" $component) }}
app.kubernetes.io/instance: {{ $context.Release.Name }}
app.kubernetes.io/component: {{ $component }}
{{- end }}