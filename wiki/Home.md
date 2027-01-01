# SigmaOS-doctor

System diagnostics — checks boot/session, display, network, audio, disk, and update health with plain-language results and safe next steps.

**Status:** Stable · shell · GPL-3.0-or-later

## Component Contract

- **Provides:** `system_diagnostics`
- **Depends on:** none declared
- **Test evidence:** `Shell script syntax validated`
- **Next milestone:** Integration with sigmaos-update remediation hints

## Overview

System diagnostics for SigmaOS. Checks boot/session, display, network,
audio, storage, updates, and security health, then prints plain-language
results with safe next steps.

- **Category:** System
- **Kind:** system_tool
- **Language:** Bash

## Usage

```sh
sigmaos-doctor          # run all checks
```

Checks performed:

- **Identity** — os-release info, live ISO detection
- **Boot / Session** — user context, session type
- **Display / Desktop** — compositor, Hyprland, portals
- **Network** — connectivity, DNS, default route
- **Audio** — PipeWire/WirePlumber services
- **Storage** — disk usage, filesystem type
- **Updates / Packages** — pending package updates
- **Security** — secure boot, disk encryption, firewall state

Exit codes: `0` all checks passed, `1` warnings present, `2` failures.

## Build & Test

```sh
bash -n sigmaos-doctor
./sigmaos-doctor
```

## Debian package

`scripts/build-deb.sh` packs the script as `sigmaos-doctor` (`Architecture: all`)
for the SigmaOS `trixie-sigmaos` apt overlay; version comes from
`COMPONENT.toml` + `-1` (override with `SIGMAOS_DEB_VERSION`).

```sh
scripts/build-deb.sh --output=dist
```

Publish via `SigmaOS-pkgs-deb/scripts/publish-deb.sh`.

Part of the SigmaOS multi-repository component ecosystem.

## What's next

- Declared next milestone: Integration with sigmaos-update remediation hints
- Regression-watch: keep parity audits green, respond to fleet issues, and document behavior changes in `wiki/`.
- Agent entry points: `AGENTS.md` (rules), `STATUS.md` (current state + fleet connections), `COMPONENT.toml` (contract), `wiki/` (full docs).

## See Also

- [SigmaOS-update-system](https://github.com/AaryanSinghChauhan09/SigmaOS-update-system) - System update manager
- [SigmaOS-pkg-solver](https://github.com/AaryanSinghChauhan09/SigmaOS-pkg-solver) - Dependency solver
- [SigmaOS-luks](https://github.com/AaryanSinghChauhan09/SigmaOS-luks) - Disk encryption manager
- [SigmaOS-tpm](https://github.com/AaryanSinghChauhan09/SigmaOS-tpm) - TPM 2.0 utility

## Links

- [Repository](https://github.com/AaryanSinghChauhan09/SigmaOS-doctor)
- [README](../README.md) · [AGENTS](../AGENTS.md) · [COMPONENT.toml](../COMPONENT.toml)
- [SigmaOS Fleet Registry](https://github.com/AaryanSinghChauhan09/SigmaOS)
- [SigmaOS Documentation](https://github.com/AaryanSinghChauhan09/SigmaOS/wiki)
