# Changelog

## Unreleased

### Added

- ship changelog.Debian.gz in .deb payload (2026-12-20, `12a6d4d`)
- pack sigmaos-doctor as a Debian binary .deb (2026-12-19, `d9c3d43`)
- support Debian live/apt/XFCE/Cinnamon, init-freedom, and BT/CUPS in sigmaos-doctor (2026-12-18, `e72aeac`)
- report journal error count and coredump count in diagnostics (2026-12-07, `46c4d15`)
- firewall ruleset check + SigmaOS fleet presence section; fix pacman version parse (2026-12-06, `bb8bf14`)
- prefer sigmaos-pacman over system pacman (2026-12-03, `2d8598a`)
- Add CONTRIBUTING.md (2026-12-02, `b82b03a`)
- Add SECURITY.md (2026-12-02, `5e3d628`)
- Add docs directory (2026-12-02, `be8702d`)
- Add CHANGELOG.md (2026-12-02, `96de7fd`)
- Add CI workflow and normalize formatting (2026-11-30, `1db6fc4`)
- Add missing component files (2026-11-30, `c91d7e2`)

### Fixed

- strip ELF payload and repair changelog test (2026-12-20, `8e8a467`)
- emit changelog.Debian.gz and license reference in .deb (2026-12-20, `6839e58`)
- pacman version parse for wrapper PMs (2026-12-06, `b657d55`)

### Changed

- GPU/driver detection probe (2026-12-20, `cf444aa`)
- Wi-Fi link state, print queues, suspend-to-RAM checks (2026-12-20, `0ebe2b5`)
- report user-unit failures and dedupe storage output (2026-12-07, `04a6d91`)
- name failed systemd units and check NTP sync (2026-12-06, `7596ecd`)
- Remove broken Rust manifest — component is bash (format=bash in COMPONENT.toml) (2026-11-30, `40a0992`)
- Update .gitignore for Rust build artifacts (2026-11-30, `d4d73b1`)
- Initial SigmaOS-doctor component (2026-11-29, `b64e767`)
