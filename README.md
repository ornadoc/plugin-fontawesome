<p><a href="https://ornadoc.com"><img src="https://ornadoc.com/logo.svg" alt="Ornadoc" height="40"></a></p>

# fontawesome

An [Ornadoc](https://ornadoc.com) plugin that puts [Font Awesome](https://fontawesome.com) icons in your text with `:fa[name]`: more than 2,000 free solid, regular and brand icons. It works offline and in PDFs.

```markdown
:fa[rocket] Launch day   :fa[regular heart] Loved   :fa[brands github] Source

::: card title:":fa[chart-line] Revenue"
Up 12% this quarter.
:::
```

## Installation

You need the `orna` CLI, see [installing Ornadoc](https://github.com/ornadoc/ornadoc#install). Then:

```sh
orna plugin add https://github.com/ornadoc/plugin-fontawesome   # or a local folder: orna plugin add ./plugin-fontawesome
orna plugin list                                        # fontawesome should be listed
```

`orna plugin add` copies the plugin into your plugins folder:

| System | Folder |
|--------|--------|
| Linux | `~/.config/orna/plugins/fontawesome` |
| macOS | `~/Library/Application Support/orna/plugins/fontawesome` |
| Windows | `%AppData%\orna\plugins\fontawesome` |

Set `ORNA_PLUGINS=/path/to/folder` to use another folder, for example one in your project so CI uses the same plugins. Update with `orna plugin update fontawesome`, remove with `orna plugin remove fontawesome`.

Without the plugin, `:fa[rocket]` stays as text.

## Usage

Write `:fa[` the icon name `]`. Names are the ones on [fontawesome.com/icons](https://fontawesome.com/search?ic=free), without the `fa-` prefix. Put the style first for regular or brand icons:

| You write | Icon |
|-----------|------|
| `:fa[star]` | solid star (solid is the default) |
| `:fa[regular star]` | outlined star |
| `:fa[brands github]` | GitHub logo |

Icons work anywhere inline text does: paragraphs, headings, lists, tables, and `title:` of cards and boxes. They take the text's color and size, and CSS properties in braces change them:

```markdown
:fa[circle-check]{color:#16a34a} Passed   :fa[triangle-exclamation]{color:#d97706 font-size:1.5em} Warning
```

An unknown name shows as a `?` icon, and a label that is not `[style] name` stays as plain text, so mistakes are easy to spot.

## How it works

- **Bundled:** Font Awesome Free 7.3.1 (SVG + JS) ships with the plugin, so no network is needed when you build or view a page.
- **Only where used:** the script (about 1.6 MB) is added only to pages that have an icon. In a website and in `orna preview` it is a separate file the browser caches.
- **Drawn as SVG:** icons are inline SVG, hidden from screen readers (`aria-hidden`), so they are decoration next to text, never the only label.

## Documentation

- [fontawesome plugin page](https://ornadoc.com/plugins/fontawesome/)
- [All Ornadoc plugins](https://ornadoc.com/plugins/) and [how to write your own](https://ornadoc.com/plugins/#write-your-own)

## Development

The self-test installs the plugin in a temporary folder, builds a page and checks the icons. It uses `orna` from your `PATH`, or the one in `ORNA`:

```sh
ORNA=/path/to/orna ./test.sh
```

## Security

Please report vulnerabilities privately through [GitHub's private vulnerability reporting](https://github.com/ornadoc/ornadoc/security/advisories/new), not in a public issue.

## License

MIT - see [LICENSE](LICENSE). Bundled Font Awesome Free: icons CC BY 4.0, code MIT, see [fontawesome.LICENSE](fontawesome.LICENSE).
