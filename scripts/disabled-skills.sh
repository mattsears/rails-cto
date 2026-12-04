#!/usr/bin/env bash
# Sourced by the gate hooks. RAILS_CTO_DISABLED_SKILLS is a comma-separated list
# of skills a project has turned off, such as "rails-cto-minitest,rails-cto-qa".
# Set it per project in .claude/settings.json under "env". A disabled skill is
# never required by a gate.

# Succeeds when the named skill (with or without its leading slash) is disabled.
skill_disabled() {
  local skill="${1#/}"
  local disabled
  disabled=",$(echo "${RAILS_CTO_DISABLED_SKILLS:-}" | tr -d '[:space:]/'),"
  [[ "$disabled" == *",${skill},"* ]]
}
