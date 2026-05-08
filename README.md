<p>
  <a href="https://github.com/helsingborg-stad/devcontainers-features-wp-cli">
    <img src="https://raw.githubusercontent.com/helsingborg-stad/readme.md/main/docs/images/hbg-github-logo-combo.png" alt="Helsingborg Stad logo" width="300">
  </a>
</p>

<h1>devcontainers-features-wp-cli</h1>

A Dev Container Feature collection for installing WP-CLI.

## Summary

This repository provides a `wp-cli` Dev Container Feature that installs WP-CLI in your development container.

## Usage

```json
{
  "image": "mcr.microsoft.com/devcontainers/base:ubuntu",
  "features": {
    "ghcr.io/helsingborg-stad/devcontainers-features-wp-cli/wp-cli:1": {
      "version": "2.12.0"
    }
  }
}
```

Set `version` to one of the supported releases: `2.10.0`, `2.11.0`, or `2.12.0`.

## Testing

Run feature tests with:

```bash
devcontainer features test -f wp-cli .
```

## License

Distributed under the MIT License. See [LICENSE](./LICENSE).
