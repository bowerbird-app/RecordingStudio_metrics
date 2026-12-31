# Migration Notes

## Current Requirements

- Ruby 3.3 or newer
- Rails 8.1 or newer
- Recording Studio `>= 7.0`, `< 8.0` (GitHub tag `v7.17.0`, `~> 7.17`, in the root and dummy Gemfiles)
- Accessible dummy tag `v0.70.0` and Root Switchable dummy tag `v0.22.1`
- Admin dummy tag `v2.34.1`, Orderable dummy tag `v0.12.4` (`require: false`), and Logs dummy tag `v0.9.0`
- API dummy tag `v1.33.0`, Moveable dummy tag `v6.1.1` (`require: false`), Icons dummy tag `v0.5.0` (`require: false`)
- Trashable dummy tag `v1.3.4` (`require: false`) and Cache dummy tag `v0.10.0`
- FlatPack GitHub tag `v0.5.42` (`~> 0.5`). Recording Studio 7.17 requires FlatPack `>= 0.5.19`.
- Hosts MUST run the Recording Studio 7.4, 7.5 and 7.7 migrations if they have not. This dummy does not copy those migrations.
- Dummy `config/recording_studio_api.yml` sets `root_type: Workspace` so API 1.31 can boot. API 1.26 requires that type on every API, including public.
- Hosts moving to FlatPack 0.2 remove the manual `flat_pack/heroicons` importmap pin and any `flat-pack--icon` controller registration. The dummy importmap does not pin heroicons.
- Dummy copies Recording Studio migration `20261114090000_add_root_recording_id_to_recording_studio_events` so events store `root_recording_id`
- Public RubyGems and GitHub access for dependency installation

## Verification

Install both bundles and run the complete gem and dummy app test path:

```bash
bundle install
BUNDLE_GEMFILE=test/dummy/Gemfile bundle install
bundle exec rake test:all
```

Run the dummy app from its directory for browser verification:

```bash
cd test/dummy
bin/dev
```

Use the [FlatPack repository](https://github.com/bowerbird-app/flatpack) and the live FlatPack demo linked from the top-level README for current component documentation.
