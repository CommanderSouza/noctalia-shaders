# Ricardo's Umbriel shaders

This repository follows the community-umbriel-shaders kind/name layout. The
two original shader sources, including their original MIT license files, are
kept unchanged under `border/` and `cursor/`.

| Effect | Preset |
| --- | --- |
| `border/accent-lightning-runner/` | `accent-lightning-runner` |
| `cursor/shake-ring-accent/` | `shake-ring-accent` |

Each effect's `config.toml` is an example to merge into Umbriel's config, not
a file to include. `effect.toml` and `shader.glsl` must stay together.

`tools/catalogue.py` is adapted from the upstream shader catalogue generator and
identifies this repository as the source. After the files are committed, a
published catalogue can be generated from a full commit ID:

```sh
python3 tools/catalogue.py --revision "$(git rev-parse HEAD)" --output catalogue.json
```

The installed `barrulus/umbriel-shaders` plugin currently reads a hard-coded
GitHub catalogue and GitHub raw files. It cannot be pointed at this repository
through Noctalia's plugin source settings. Publishing a catalogue here alone
does not make the installed plugin use it. Until that plugin supports another
shader source, clone this repository to
`~/.config/umbriel/shaders/community` and merge the effect examples into
`~/.config/umbriel/config.toml` (or modify the plugin separately).

## License

My changes, and the shaders as distributed here, are free software under the GNU General Public License, version 3 or (at your option) any later version. See [LICENSE](LICENSE). The upstream code each folder is based on keeps its MIT notice in that folder.

## Credits

Thanks to these open source projects:

- [Community Umbriel shaders](https://github.com/noctalia-dev/community-umbriel-shaders) and Barrulus (MIT): both effects are adapted from its presets (Accent Runner and Accent Pulse for the border, Shake Locator and Cursor Ring for the cursor), and `tools/catalogue.py` from its catalogue generator. Their MIT notices are kept.
- [Umbriel](https://github.com/noctalia-dev/umbriel) (MIT): the compositor these shaders run in.
