---
front-matter-title: update-yere-hospital-visit-note
category: maintenance-scripts
category-label: Maintenance Scripts
source_file: code/maintenance-scripts/update-yere-hospital-visit-note.sql
last_updated: 2026-12-14
status: active
lifecycle: production
program_scope: single
programs:
  - yere
tags:
  - pathway-event
  - yere-hospital-visit-note
schema_version: 1.0
---

# Updating Hospital Visit Note No Reason Variable

## Purpose

This report updates the YERE Hospital Visit No Reason variable to backdate this new variable with master item ids that match to their old HTML text output. The Hospital Visit No Reason originally was written as an HTML output, but kept being tweaked over time. It was identified that updating this question to a master item list would be stable long term for changes to this variable. A new variable contains the master item id, while the old values stayed in the table but won't be added to any longer. This code converts the old HTML output into a master item id in the new variable. 

## Compliance Scope


## Usage Notes


<!---DEPENDENCIES-START--->
<!---DEPENDENCIES-END--->

<!---CHANGELOG-START--->
## Changelog

<!---CHANGELOG-END--->
