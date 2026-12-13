#!/usr/bin/env bash
# Wrapper: Feynman 0.5.83 installed under /workspace/feynman-setup/npm-global, telemetry off
export PATH=/workspace/feynman-setup/npm-global/bin:$PATH
export FEYNMAN_TELEMETRY=off
exec feynman "$@"
