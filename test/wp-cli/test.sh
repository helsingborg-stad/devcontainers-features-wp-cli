#!/bin/bash
set -e

source dev-container-features-test-lib

check "wp command is available" bash -c "command -v wp"
check "wp cli default version 2.12.0" bash -c "wp --allow-root --version | grep 'WP-CLI 2.12.0'"

reportResults
