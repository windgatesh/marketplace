# Windgate plugins

The plugins and themes you can install from **Settings › Plugins › Marketplace** in [Windgate](https://github.com/windgatesh/windgate).

| Plugin | What it does |
|---|---|
| [Day and Night](plugins/day-night) | Changes to a light theme in the morning and back to a dark one in the evening |
| [Disk Watch](plugins/disk-watch) | Warns you when a server you connect to has a disk that is almost full |
| [Docker Status](plugins/docker-status) | Shows how many containers run on the server you are in |
| [Log Colors](plugins/log-colors) | Colors log levels and HTTP errors in the terminal |
| [Tidal](plugins/tidal) | Two calm sea themes, for the night and for the day |

## Make one

A plugin is a folder with a `plugin.json`. A theme only needs a JSON file with its colors. Anything else is written in Lua.

```
plugins/
└── my-plugin/          # the same name as its id
    ├── plugin.json
    ├── main.lua        # for new functions
    └── themes/
        └── mine.json   # for themes
```

The [plugin guide](https://github.com/windgatesh/windgate/blob/main/docs/plugins.md) lists every field, permission and function.

To try yours, copy its folder into the plugins folder (**Settings › Plugins › Plugins folder**), press **Reload** and turn it on.

## Publish it

1. Fork this repository and add your folder inside `plugins/`.
2. Open a pull request. A check reads it with the same code as Windgate and says what is wrong.
3. Once it is merged, it appears in the marketplace a few minutes later.

To update a plugin, raise its `version` in the same pull request. Without a new version nobody receives the change.

### What is accepted

- It does what its description says, and asks only for the permissions it uses.
- The code can be read: nothing minified, encoded or downloaded to be run later.
- It doesn't send data anywhere its description doesn't mention.
- You wrote it, or its license lets you publish it. Say which license in `plugin.json`.

Every plugin is reviewed before it is merged, but a review can miss things. Windgate shows what a plugin can do before you install it, and it never gives one your passwords or keys.

Found a plugin that misbehaves? [Open an issue](https://github.com/windgatesh/plugins/issues/new).

## License

[MIT](LICENSE), unless a plugin's `plugin.json` says otherwise.
