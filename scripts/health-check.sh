#!/usr/bin/env bash
# Read-only illustrative checks. Execute on an authorized host.
set -u
failures=0
JENKINS_CONTAINER=${JENKINS_CONTAINER:-jenkins}
GITLAB_CONTAINER=${GITLAB_CONTAINER:-gitlab}
AGENT_CONTAINER=${AGENT_CONTAINER:-linux-agent-example}
JENKINS_UNIT=${JENKINS_UNIT:-container-jenkins.service}
GITLAB_UNIT=${GITLAB_UNIT:-container-gitlab.service}

check() {
  local label=$1
  shift
  printf '\n=== %s ===\n' "$label"
  if "$@"; then
    printf 'PASS: %s\n' "$label"
  else
    printf 'FAIL: %s\n' "$label" >&2
    failures=$((failures + 1))
  fi
}

container_running() {
  local state
  state=$(podman inspect --format '{{.State.Running}}' -- "$1") || return 1
  [[ "$state" == true ]]
}

check 'Jenkins service active' systemctl is-active "$JENKINS_UNIT"
check 'GitLab service active' systemctl is-active "$GITLAB_UNIT"
check 'Jenkins container running' container_running "$JENKINS_CONTAINER"
check 'GitLab container running' container_running "$GITLAB_CONTAINER"
check 'Build agent running' container_running "$AGENT_CONTAINER"
check 'Root filesystem inventory' df -hT /
check 'Agent Java runtime' podman exec -- "$AGENT_CONTAINER" java -version
check 'Agent Java compiler' podman exec -- "$AGENT_CONTAINER" javac -version
check 'Agent Git' podman exec -- "$AGENT_CONTAINER" git --version
printf '\nFailed checks: %d\n' "$failures"
(( failures == 0 ))
