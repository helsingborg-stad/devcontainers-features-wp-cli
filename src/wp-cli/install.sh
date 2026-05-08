#!/bin/sh
set -e

echo "Activating feature 'wp-cli'"
echo "Requested WP-CLI version: ${VERSION}"

install_packages() {
    apt-get update
    apt-get -y install --no-install-recommends ca-certificates php-cli wget
    rm -rf /var/lib/apt/lists/*
}

install_wp_cli() {
    case "${VERSION}" in
        "2.10.0")
            wpCliChecksum="4c6a93cecae7f499ca481fa7a6d6d4299c8b93214e5e5308e26770dbfd3631df"
            ;;
        "2.11.0")
            wpCliChecksum="a39021ac809530ea607580dbf93afbc46ba02f86b6cffd03de4b126ca53079f6"
            ;;
        "2.12.0")
            wpCliChecksum="ce34ddd838f7351d6759068d09793f26755463b4a4610a5a5c0a97b68220d85c"
            ;;
        *)
            echo "Unsupported WP-CLI version: ${VERSION}"
            exit 1
            ;;
    esac

    wpCliDownloadUrl="https://github.com/wp-cli/wp-cli/releases/download/v${VERSION}/wp-cli-${VERSION}.phar"

    wget --no-check-certificate -q "${wpCliDownloadUrl}" -O /usr/local/bin/wp
    echo "${wpCliChecksum}  /usr/local/bin/wp" | sha256sum -c -
    chmod +x /usr/local/bin/wp
}

install_packages
install_wp_cli

wp --allow-root --version
