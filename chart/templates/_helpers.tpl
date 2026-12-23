{{/* The ranges as a JSON list: IPv4, the same ranges as a dual-stack socket shows them, IPv6. */}}
{{- define "ports.ranges" -}}
{{- $v4 := list }}{{ $mapped := list }}{{ $v6 := list -}}
{{- range . }}
  {{- if contains ":" . }}
    {{- $v6 = append $v6 . }}
  {{- else }}
    {{- $parts := splitList "/" . }}
    {{- $v4 = append $v4 . }}
    {{- $mapped = append $mapped (printf "::ffff:%s/%d" (index $parts 0) (add 96 (atoi (index $parts 1)))) }}
  {{- end }}
{{- end }}
{{- concat $v4 $mapped $v6 | toJson -}}
{{- end -}}

{{/* "true" for a policy that is to be installed. Takes root, name and category. */}}
{{- define "ports.enabled" -}}
{{- $v := .root.Values -}}
{{- $settings := index $v.settings .name | default dict -}}
{{- $needs := "" -}}
{{- if and (eq .name "k8s-api-from-container") (not $settings.addresses) }}{{ $needs = "addresses" }}{{ end -}}
{{- if and (eq .name "connection-outside-subnet") (not $settings.namespaces) }}{{ $needs = "namespaces" }}{{ end -}}
{{- if hasKey $v.policies .name -}}
  {{- $on := index $v.policies .name -}}
  {{- if and $on $needs }}{{ fail (printf "%s needs settings.%s.%s" .name .name $needs) }}{{ end -}}
  {{- $on -}}
{{- else -}}
  {{- $slow := hasPrefix "files-" (index .ports .name).batch -}}
  {{- and (index $v.categories .category) (not $needs) (or (not $slow) $v.openFilePolicies) | ternary "true" "false" -}}
{{- end -}}
{{- end -}}
