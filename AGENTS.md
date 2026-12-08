# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs and configures the rsyslog service as a client. Its main states are `rsyslog` (package, config, service) and `rsyslog.clean` (the reverse). The config state writes one `<config_dir>/<host>.conf` file (default `/etc/rsyslog.d`) for each entry in `remote_hosts`, using plain TCP or UDP. Both `remote_hosts` and `config_dir` come from `mapdata`, so they follow the `map.jinja` layering (usually `rsyslog:lookup` in pillar). A host with `encrypted` or `relp` set makes the state fail, because those options are not supported. CI tests it on AlmaLinux 8 and 9.

### Formula-specific files

- `rsyslog/parameters/`: YAML defaults and per-OS values, loaded by `rsyslog/map.jinja` through `rsyslog/libmapstack.jinja`. The package name, service name, and `config_dir` come from these files.
- `rsyslog/_mapdata/`: the `rsyslog._mapdata` state writes the loaded map data to `/tmp/salt_mapdata_dump.yaml`. `rsyslog/init.sls` does not include it.
