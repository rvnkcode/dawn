#!/usr/bin/env bash
# Run taskwarrior in a sandbox
set -euo pipefail

: "${TW_SANDBOX:?set it first, e.g. export TW_SANDBOX=\$(mktemp -d)}"
if [[ "$TW_SANDBOX" != /* ]]; then
    echo "tw-sandbox.sh: TW_SANDBOX must be an absolute path: $TW_SANDBOX" >&2
    exit 1
fi

mkdir -p "$TW_SANDBOX/data"
if [[ ! -e "$TW_SANDBOX/taskrc" ]]; then
    cat >"$TW_SANDBOX/taskrc" <<RC
data.location=$TW_SANDBOX/data
hooks.location=$TW_SANDBOX/hooks
confirmation=off
news.version=99.0.0
# The default without "override" and "news", which add noise to every call.
verbose=affected,blank,context,edit,header,footnote,label,new-id,project,special,sync,recur
RC
fi

unset TASKDATA
export TASKRC="$TW_SANDBOX/taskrc"
exec task "$@" </dev/null
