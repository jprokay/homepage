{{- /* Rendered by Caddy from /api/profile.json. Edit that file for work history. */ -}}
{{- $profile := readFile "/api/profile.json" | fromJson -}}
{{- $person := $profile.person -}}
# About {{ $person.name }}

{{ $person.headline }}

{{ $person.summary }}

## Work history
{{ range $job := $profile.work_history }}
### {{ $job.company }}

**{{ $job.title }}, {{ toDate "2006-01" $job.start | date "January 2006" }} to {{ if $job.end }}{{ toDate "2006-01" $job.end | date "January 2006" }}{{ else }}present{{ end }}**
{{ if $job.roles_note }}
{{ $job.roles_note }}
{{ end }}
{{ range $job.highlights -}}
- {{ . }}
{{ end -}}
{{ if $job.technology -}}
- Technology: {{ join ", " $job.technology }}.
{{ end -}}
{{ end }}
## Education
{{ range $profile.education }}
- {{ .degree }}, {{ .school }} ({{ .start }} to {{ .end }})
{{- end }}

## Consulting

I help startups and scaleups hire engineers and build practical AI-assisted development workflows with tools such as Pi and Claude Code. See the [agent homepage](https://jprokay.com/agent.md) for details.

## Links

- [GitHub](https://github.com/jprokay)
- [LinkedIn](https://www.linkedin.com/in/julian-prokay/)
- [Bandcamp](https://bandcamp.com/jbeard)

Structured version: [profile.json](https://jprokay.com/api/profile.json)
