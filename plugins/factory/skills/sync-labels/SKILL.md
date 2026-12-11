---
name: sync-labels
description: Creates or updates the AlpAcademy GitHub labels (type, status, input-needed, skill) on a repository. Use when setting up a repository for the factory, or after the label list changes.
---

# Sync labels

Run [scripts/sync-labels.sh](scripts/sync-labels.sh) by its full path, from inside the target repository. To target another repository, pass `owner/repo` as the argument.

It needs `gh`, logged in with access to the repository. Existing labels are updated, and labels that are not in the list are left untouched.

Report the result, including any label that failed.

To add or change a label, edit the list in the script.
