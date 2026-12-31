# Recording Studio kit pin update

Copied addons now start on the Support host-kit floor.

- Gemspec: `add_dependency "recording_studio", ">= 7.0", "< 8.0"`
- Dummy GitHub tags: Recording Studio `v7.17.0`, Accessible `v0.70.0`, Root Switchable `v0.22.1`, API `v1.33.0`, Moveable `v6.1.1`, Icons `v0.5.0`, Admin `v2.34.1`, Orderable `v0.12.4`, Logs `v0.9.0`, Trashable `v1.3.4`, Cache `v0.10.0`, FlatPack tag `v0.5.42`
- Root and dummy Rails locks both `8.1.4`
- Authenticated dummy layout: `recording_studio_layout` plus FlatPack CSS/JS
- Hooks and BaseService come from core; do not copy them into a new addon
- Recordable declarations remain required
