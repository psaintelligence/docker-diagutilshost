# Docker DiagUtilsHost

[![Container Build & Publish](https://github.com/psaintelligence/docker-diagutilshost/actions/workflows/docker-publish.yml/badge.svg)](https://github.com/psaintelligence/docker-diagutilshost/actions/workflows/docker-publish.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://github.com/psaintelligence/docker-diagutilshost/blob/main/LICENSE)

Maintained by **[PSA Intelligence](https://github.com/psaintelligence)**.

An Ubuntu 26.04 (`resolute`) diagnostic toolbox container packed with network, database, system, and Docker CLI utilities for debugging container environments and Kubernetes clusters.

## Features

- Built on digest-pinned `ubuntu:26.04` with a single consolidated package layer.
- Includes network (`curl`, `dig`, `httping`, `iperf3`, `ip`, `nc`, `nmap`, `tcpdump`, `traceroute`), database (`mysql`, `psql`, `redis-cli`), system (`conntrack`, `htop`, `lsof`, `psmisc`, `strace`), and container (`docker`) diagnostic tools.
- Intentionally runs as `root` so packet capture (`tcpdump`), tracing (`strace`), connection tracking (`conntrack`), and raw-socket scanning (`nmap`) work out of the box when attached to a debug namespace or pod.

## Quick Start

**GitHub Container Registry (Primary):** `ghcr.io/psaintelligence/diagutilshost:latest`
**Docker Hub (Secondary Mirror):** `psaintelligence/diagutilshost:latest`

| Registry | Package Page | Pull Command |
| --- | --- | --- |
| **GitHub Container Registry (Primary)** | https://github.com/psaintelligence/docker-diagutilshost/pkgs/container/diagutilshost | `docker pull ghcr.io/psaintelligence/diagutilshost:latest` |
| **Docker Hub (Secondary)** | https://hub.docker.com/r/psaintelligence/diagutilshost | `docker pull psaintelligence/diagutilshost:latest` |

```bash
# Interactive diagnostic shell
docker run --rm -it ghcr.io/psaintelligence/diagutilshost:latest

# Debug another container's network namespace
docker run --rm -it --network container:<target-container> \
  --cap-add=NET_ADMIN --cap-add=NET_RAW \
  ghcr.io/psaintelligence/diagutilshost:latest

# Kubernetes ephemeral debug container
kubectl debug -it <pod> --image=ghcr.io/psaintelligence/diagutilshost:latest
```

### Docker Compose

See [`examples/docker-compose.yml`](examples/docker-compose.yml) for a ready-to-use interactive/attachable service definition.

## Included Tools

| Category | Packages / Tools |
| --- | --- |
| **Networking** | `bind9-dnsutils` (`dig`, `nslookup`), `conntrack`, `curl`, `httping`, `iperf3`, `iproute2` (`ip`, `ss`), `iputils-ping`, `mtr-tiny` (`mtr`), `net-tools`, `netcat-openbsd` (`nc`), `nmap`, `openssh-client`, `openssl`, `socat`, `tcpdump`, `traceroute`, `wget` |
| **Databases** | `mysql-client`, `postgresql-client`, `redis-tools` |
| **System & Files** | `bash`, `htop`, `jq`, `lsof`, `psmisc`, `strace`, `vim` |
| **Containers** | `docker-ce-cli` |

## Security & Verification

All `v*` release images are scanned with Trivy, signed with keyless Sigstore Cosign (GitHub Actions OIDC), and published with GitHub Artifact Attestations (SLSA provenance and CycloneDX SBOM) on GHCR.

```bash
# Verify GitHub SLSA build provenance (GHCR)
gh attestation verify oci://ghcr.io/psaintelligence/diagutilshost:latest \
  --owner psaintelligence

# Verify GitHub CycloneDX SBOM attestation (GHCR)
gh attestation verify oci://ghcr.io/psaintelligence/diagutilshost:latest \
  --owner psaintelligence \
  --predicate-type https://cyclonedx.org/bom

# Verify Sigstore Cosign keyless signature (GHCR or Docker Hub)
cosign verify ghcr.io/psaintelligence/diagutilshost:latest \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  --certificate-identity-regexp '^https://github\.com/psaintelligence/github-workflows-public/\.github/workflows/container-publish\.yml@'
```

## Building from Source & Local Testing

| Build `ARG` | Default | Description |
| --- | --- | --- |
| `COMMIT_REF` | `unknown` | OCI `org.opencontainers.image.version` label |
| `COMMIT_HASH` | `unknown` | OCI `org.opencontainers.image.revision` label |
| `BUILD_DATE` | `unknown` | OCI `org.opencontainers.image.created` label |

```bash
make build  # Build local image with Git/date OCI labels
make lint   # Run Hadolint, ShellCheck, compose, and README checks
make test   # Run container smoke tests (./tests/run.sh)
make scan   # Run Trivy vulnerability scan (HIGH,CRITICAL)
make check  # Run lint, test, and scan
```

Or run directly:

```bash
docker build -t ghcr.io/psaintelligence/diagutilshost:local .

# Run container smoke tests
./tests/run.sh
```

## Credits & License

- Container repository: [psaintelligence/docker-diagutilshost](https://github.com/psaintelligence/docker-diagutilshost)
- License: MIT License — see [LICENSE](LICENSE).
