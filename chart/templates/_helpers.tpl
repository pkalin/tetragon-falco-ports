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

{{/* The version of Tetragon, read from the image of its agent. Takes a list of DaemonSets. Empty when none of them says it. */}}
{{- define "ports.tetragonVersion" -}}
{{- $found := "" -}}
{{- range . }}
  {{- if eq (dig "metadata" "labels" "app.kubernetes.io/name" "" .) "tetragon" }}
    {{- range (dig "spec" "template" "spec" "containers" (list) .) }}
      {{- if eq .name "tetragon" }}
        {{- $tag := regexFind ":v?[0-9]+\\.[0-9]+\\.[0-9]+" (.image | splitList "@" | first) }}
        {{- if $tag }}{{ $found = $tag | trimPrefix ":" | trimPrefix "v" }}{{ end }}
      {{- end }}
    {{- end }}
  {{- end }}
{{- end }}
{{- $found -}}
{{- end -}}

{{/* Stops an install on a Tetragon that is known to be too old. An unknown version passes, as does helm template. */}}
{{- define "ports.checkTetragon" -}}
{{- if .Values.tetragonNamespace }}
  {{- $list := lookup "apps/v1" "DaemonSet" .Values.tetragonNamespace "" }}
  {{- $version := include "ports.tetragonVersion" (dig "items" (list) $list) }}
  {{- if and $version (semverCompare "<1.8.0" $version) }}
    {{- fail (printf "Tetragon %s runs in the namespace %s, the policies need 1.8 or newer. Set tetragonNamespace to \"\" to install anyway." $version .Values.tetragonNamespace) }}
  {{- end }}
{{- end }}
{{- end -}}
