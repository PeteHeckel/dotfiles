#!/bin/sh
# Source this script to execute the prompt command and explicitly log all actions
# to be able to trace timing and evaluate performance

# This script must be sourced, not executed. Check that first
if ! (return 0 2>/dev/null); then
    echo "This script must be sourced, not executed" >&2
    echo "    source $0"
    exit 1
fi 

# Redirect trace output to a file

PROMPT_TRACE_LOG="/tmp/prompt_trace.log"
exec 5> $PROMPT_TRACE_LOG
BASH_XTRACEFD=5
PS4='+ $EPOCHREALTIME ($BASH_SOURCE:$LINENO): ${FUNCNAME[0]:+${FUNCNAME[0]}(): }'

# Enable tracing, trigger one prompt cycle, then disable
set -x
eval "$PROMPT_COMMAND"
: "${PS1@P}"
set +x
exec 5>&-

cat ${PROMPT_TRACE_LOG}
echo "Prompt startup log also available at ${PROMPT_TRACE_LOG}"

