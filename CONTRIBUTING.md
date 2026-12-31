# Publish a plugin

You can do all of this on the GitHub website or with git.

## 1. Copy a template

| You want to make | Copy |
|---|---|
| A theme | [`templates/my-theme`](templates/my-theme) |
| Something with functions | [`templates/my-plugin`](templates/my-plugin) |

Put the copy in `plugins/` and give the folder the name of your plugin, in lowercase and with hyphens: `plugins/night-owl`. Write that same name as the `id` in `plugin.json`.

Already have a VS Code theme? Put its `.json` in your `themes` folder. Windgate reads it as it is.

The [plugin guide](https://github.com/windgatesh/windgate/blob/main/docs/plugins.md) has every field, permission and function.

Write in `README.md` what it does and how to use it. Windgate shows it on your plugin's page. Text, lists, tables, code and links work. Images and HTML are left out.

If you want your own background on that page, add `banner.png` or `banner.jpg`, about 1600 x 400 and up to 2 MB. Without one, Windgate draws its own.

## 2. Try it

In Windgate, open **Settings › Plugins › Plugins folder**, copy your folder there, press **Reload** and turn it on.

## 3. Open a pull request

A check runs in about a minute. If something is wrong, open its **Summary**: it says what to fix and in which file.

After that, a person reads the plugin. It is accepted if:

- It does what its description says, and asks only for the permissions it uses.
- Its code can be read. Nothing minified, encoded, or downloaded to be run.
- It says in its description if it sends data anywhere.
- You wrote it, or its license lets you publish it.

Once merged, it is in the marketplace a few minutes later.

## Update it

Change your files and raise `version`. If you don't, the check asks for it, because nobody would receive the change.

## Remove it

Open a pull request that deletes the folder. Those who already have it keep it.
