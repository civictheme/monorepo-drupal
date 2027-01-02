# CivicTheme Drupal theme

Drupal component-based theme built on the CivicTheme UI Kit.

----

## Introduction

CivicTheme provides components and data structures to enhance end-user and
editorial experiences out-of-the-box.

The [UI kit](https://github.com/civictheme/uikit)
is a CMS-agnostic HTML/CSS/JS framework based on Atomic Design principles.

The Drupal theme provides full integration and ships with the UI Kit.

This theme is a [starterkit](https://www.drupal.org/docs/core-modules-and-themes/core-themes/starterkit-theme):
sites generate their own theme from it with core's `generate-theme` command
and own the result. The CivicTheme content model (content types, paragraph
types, fields, displays, views) ships separately as
[Drupal recipes](https://www.drupal.org/docs/extending-drupal/drupal-recipes)
applied at install time, so it stays
CivicTheme-owned and upgradable while the generated theme is yours. The
recipes live in the starterkit's `recipes/` directory and are applied from
there, never forked into generated themes.

## Installation

> [!IMPORTANT]
> For Drupal theme installation instructions, see [Installation instructions](https://docs.civictheme.io/installation/drupal-theme)

### Generating a site theme

Generate your site's theme from the starterkit, then install it:

```bash
php core/scripts/dr generate-theme your_theme --name "Your Theme" \
  --starterkit <starterkit_machine_name> --path themes/custom
```

Core renames the kit's identity (machine name, namespace, libraries, SDC
component namespace, hook classes) to your theme's. CivicTheme's content
model names — bundles, `field_c_*` fields, `civictheme_*` hooks and
provisioning functions, `ct-*` classes and the `@civictheme/uikit`
dependency — are deliberately not part of that identity and survive, so the
recipes and components keep working in the generated theme.

Run `npm install` in the starterkit before generating: its `components/` and
`tokens/` directories are copies from the pinned UI Kit, made on install, and
generation stops when either is absent.

The generated theme receives both directories and tracks them in git from
then on:

- `components/`: every component's Twig, Sass, JavaScript and compiled CSS,
  under your theme's component namespace.
- `tokens/color.json` and `tokens/color.meta.json`: every colour. Edit a
  value there, or with `npm run tokens:set -- <token.path> --light "#1a2b3c"`,
  and `npm run dist` builds it into `dist/<your_theme>.variables.css`.
  `npm run tokens:check` reports contrast and `npm run tokens:generate`
  derives the palette from the three brand colours. The brand colours ship as
  `--ct-color-brand1`, `--ct-color-brand2` and `--ct-color-brand3` for your
  own components; the shipped components read the palette.
  `npm run tokens:ingest -- <Light.tokens.json> <Dark.tokens.json>` merges a
  Figma export of the colour variables into `tokens/color.json`.

After generating, build the front end:

```bash
cd themes/custom/your_theme && npm install
```

Then enable the theme and apply the content model recipes from the kit —
see `recipes/README.md` in the starterkit.

**Your theme, your responsibility**: the generated theme belongs to your
site. Its components and colours are edited in place; the `@civictheme/uikit`
npm dependency supplies the `civictheme-tokens` build command and nothing
else. Improvements in the kit or the UI Kit are adopted by regenerating and
porting your changes. There is no update hook path for generated themes.

### Installing the kit directly

The kit follows the UI Kit: `npm install` copies `components/` and `tokens/`
from the pinned commit, both are ignored by git, and `ahoy bump-uikit` moves
the pin. A component or colour change for the kit is made in the UI Kit.

The kit is a working theme and can be enabled as-is — this is how the demo
and CI run it. Site builds should generate their own theme instead.

## Development

### Local development

Provided that you have PHP installed locally, you can develop an extension using
the provided scripts.

#### Build

Run `.devtools/assemble.sh` (or `ahoy assemble`
if [Ahoy](https://github.com/ahoy-cli/ahoy) is installed) to start inbuilt PHP
server locally and run the same commands as in CI, plus installing a site and
your extension automatically.

#### Code linting

Run tools individually (or `ahoy lint` to run all tools
if [Ahoy](https://github.com/ahoy-cli/ahoy) is installed) to lint your code
according to
the [Drupal coding standards](https://www.drupal.org/docs/develop/standards).

```
cd build

vendor/bin/phpcs
vendor/bin/phpstan
vendor/bin/rector --clear-cache --dry-run
vendor/bin/phpmd . text phpmd.xml
vendor/bin/twig-cs-fixer
```

- PHPCS config: [`phpcs.xml`](phpcs.xml)
- PHPStan config: [`phpstan.neon`](phpstan.neon)
- PHPMD config: [`phpmd.xml`](phpmd.xml)
- Rector config: [`rector.php`](rector.php)
- Twig CS Fixer config: [`.twig-cs-fixer.php`](.twig-cs-fixer.php)

### Figma scopes

`npm run dist` builds the Figma import files to `dist/tokens/figma/`. Each
colour variable in them carries scopes. A scope decides which colour pickers
in Figma offer the variable to the designer. Scopes affect Figma alone: the
stylesheet is the same whatever a token's scopes are. A token takes any
combination of these five:

| Scope | Checkbox in Figma's variable dialog | Figma offers the variable for | Use it for |
|---|---|---|---|
| `FRAME_FILL` | Fill: Frame | The fill of a frame, which includes components and auto layout containers | Page, section and surface backgrounds |
| `SHAPE_FILL` | Fill: Shape | The fill of a shape: rectangle, ellipse, vector, icon | Component backgrounds and icons |
| `TEXT_FILL` | Fill: Text | The colour of a text layer | Text colours |
| `STROKE` | Stroke | The stroke colour of any layer | Borders, dividers and outlines |
| `EFFECT_COLOR` | Effects | The colour of an effect, such as a drop shadow | Focus rings and shadows |

A token with no scopes of its own gets `SHAPE_FILL` and `TEXT_FILL`. To change
that, add the scopes to the token's entry in `tokens/color.meta.json` and run
`npm run dist`:

```json
"color.component.promo.ribbon-color": { "figma": { "scopes": ["FRAME_FILL", "SHAPE_FILL"] } }
```

Choose the narrowest set that fits: a border colour scoped to `STROKE` stays
out of the text and fill pickers.

### Browsing SQLite database

To browse the contents of created SQLite database
(located at `/tmp/site_[EXTENSION_NAME].sqlite`),
use [DB Browser for SQLite](https://sqlitebrowser.org/).

### Switching to a new version of the UI Kit

The UI Kit is included as a dependency in the `package.json` file and then
"baked" into the theme as a part of the CI build and the release process.

Switching to a new version of the UI Kit usually take place during the release
of the Drupal theme.

```bash
# Switch to a new version v1.8.0
npm install --no-dev civictheme/uikit.git#v1.8.0
```

The development versions of the UI Kit are available as `main` or feature
branches and can be switched to during the development of the Drupal theme.

```bash
# Switch to a `main` branch
npm install --no-dev civictheme/uikit.git#main
# Run postinstall script if it has not run.
npm run postinstall
```

```bash
# Switch to a feature branch feature/my-branch
npm install --no-dev civictheme/uikit.git#feature/my-branch
# Run postinstall script if it has not run.
npm run postinstall
```

Note that this change would need to be reverted before merging the PR in the
Drupal theme so that the released version of the Drupal theme would use a
versioned release of the UI Kit.

### Updating minor dependencies

```bash
npm install -g npm-check-updates
npx npm-check-updates -u --target minor
```

---

For additional information, please refer to
the [Documentation site](https://docs.civictheme.io/drupal-theme)
