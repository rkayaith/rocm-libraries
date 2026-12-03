#!/bin/bash
# after.sh PID CMD...: run CMD after process PID exits (host side queueing).
p=$1; shift
while kill -0 $p 2>/dev/null; do sleep 15; done
exec "$@"
