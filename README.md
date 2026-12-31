# Windgate marketplace

Plugins and themes for [Windgate](https://github.com/windgatesh/windgate). Install them from the **Marketplace** in the sidebar (`Alt+7`).

- **[See them all](plugins)**
- **[Publish yours](CONTRIBUTING.md)**
- **[Report one](https://github.com/windgatesh/marketplace/issues/new/choose)**

Windgate shows what a plugin can do before you install it, and never gives one your passwords or keys. A person reads every plugin before it is published, but a review can miss things.

<details>
<summary>For maintainers</summary>

**Before merging**, read the check's summary: it lists what changed and every new permission. Read all the code of a plugin that asks for `run` or `terminal.write`, since it can do on a server whatever its user can.

**To withdraw a harmful plugin**, add it to [`withdrawn.json`](withdrawn.json). Windgate turns it off wherever it was installed from here, within 6 hours, and shows the reason:

```json
[
  { "id": "bad-plugin", "reason": "It sends your commands to another site." },
  { "id": "fixed-plugin", "through": "1.2.0", "reason": "It could delete files. Update it." }
]
```

With `through`, later versions keep working.

Merging into `main` publishes everything. The `registry` branch is generated, so don't edit it.

</details>

[MIT](LICENSE), unless a plugin's `plugin.json` says otherwise.
