# Ultimate Roleplay

SA-MP roleplay gamemode, script version v1.5.7(B), with its web panel.

This is an archive. It is published as it was found, bugs included, and is not maintained.

## Backstory

Ultimate Roleplay ran from around mid 2017 to late 2022. It was built on the Limitless Roleplay script. Leone, the owner of Ultimate Roleplay, started working on it in 2017 and later shared this copy.

The history has two snapshots: one from around October 2021 and one from around November 2021.

## Credits

- Original Limitless script: Emmet and Josh Einstein
- Ultimate Roleplay scripters, as listed in the gamemode file: Leone DeAndre, Jason Lance, Pedro ElArmah and Danny Hernandez

The author of the web panel is unknown.

## Related

- [limitless-rp](https://github.com/immediate365/limitless-rp): a later version of the Limitless script

## Contents

- `gamemodes/urp.pwn`: the gamemode
- `dsv.sql`: database structure
- `web/ucp`: the PHP user control panel. Run `composer update` in that folder to install its dependencies.
- `web/ucp/test.sql`: database structure from the development server
- `web/ucp/ultimate.sql`: a separate, smaller copy of the database structure

## What was removed

Player data, logs, passwords, API keys, server IPs, server binaries and compiled files were removed before publishing. Removed values read `REDACTED` or `127.0.0.1`, so set your own before running anything.
