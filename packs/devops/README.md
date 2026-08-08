# DevOps Pack

This pack contains playbook templates for common DevOps and SRE workflows.

## Structure

```
devops/
├── meta/
│   └── manifest.json      # Pack metadata and configuration
├── playbooks/
│   ├── incident_postmortem.md  # Incident postmortem generator
│   ├── runbook.md              # Operational runbook creator
│   └── migration_plan.md       # Migration planning checklist
└── README.md              # This file
```

## Manifest

The `manifest.json` file defines the pack:

```json
{
  "name": "devops",
  "version": "1.0.0",
  "description": "DevOps playbooks for incident management, runbooks, and migration planning",
  "playbooks": ["incident_postmortem", "runbook", "migration_plan"],
  "requires_license": false
}
```

## Usage

List playbooks in this pack:
```bash
playbook list --pack devops
```

Run a playbook from this pack:
```bash
playbook run incident_postmortem --pack devops \
  --vars incident="Service Outage" \
  --vars severity="P1" \
  --input notes.txt
```
