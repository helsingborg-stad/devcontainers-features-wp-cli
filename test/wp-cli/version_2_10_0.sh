#!/bin/bash
set -e

source dev-container-features-test-lib

check "wp cli version 2.10.0 installed" bash -c "wp --allow-root --version | grep 'WP-CLI 2.10.0'"

reportResults
