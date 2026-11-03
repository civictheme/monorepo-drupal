<p align="center">
  <a href="" rel="noopener">
  <img height=100px src="web/themes/contrib/civictheme_starter/assets/logos/logo_secondary_light_mobile.png" alt="CivicTheme logo"></a>
</p>

<h1 align="center">CivicTheme - Development source site</h1>

<p>Monorepo used to maintain CivicTheme and accompanying modules that are automatically published to other repositories on release. The Drupal theme is distributed as a starterkit: sites generate their own theme from it with Drupal core's <code>generate-theme</code> command and own the result.</p>

<div align="center">

[![GitHub Pull Requests](https://img.shields.io/github/issues-pr/civictheme/monorepo-drupal.svg)](https://github.com/civictheme/monorepo-drupal/pulls)
![GitHub release (latest by date)](https://img.shields.io/github/v/release/civictheme/monorepo-drupal)
[![CI](https://github.com/civictheme/monorepo-drupal/actions/workflows/ci.yml/badge.svg)](https://github.com/civictheme/monorepo-drupal/actions/workflows/ci.yml)
![Drupal 11](https://img.shields.io/badge/Drupal-11-blue.svg)
![LICENSE](https://img.shields.io/github/license/civictheme/monorepo-drupal)
[![RenovateBot](https://img.shields.io/badge/RenovateBot-enabled-brightgreen.svg?logo=renovatebot)](https://renovatebot.com)

[//]: # (DO NOT REMOVE THE BADGE BELOW. IT IS USED BY DREVOPS TO TRACK INTEGRATION)

[![DrevOps](https://img.shields.io/badge/DrevOps-1.17.2-blue.svg)](https://github.com/drevops/drevops/tree/1.17.2)

</div>

---

> [!Tip]
> For support, see [Getting help](https://docs.civictheme.io/getting-help) documentation

> [!IMPORTANT]
> For Drupal theme installation instructions, see [Installation instructions](https://docs.civictheme.io/installation/drupal-theme)

## First-time setup

> [!IMPORTANT]
> Create your `.env` file before building. The stack does not create it for you.
>
> ```bash
> cp .env.example .env
> ```
>
> Then set `GITHUB_TOKEN` in `.env`, otherwise Composer is rate-limited by
> GitHub and `composer install` can fail or stall. Create a
> [fine-grained personal access token](https://github.com/settings/personal-access-tokens/new)
> with repository access set to **Public repositories** (read-only) and no
> additional permissions, then paste it into `.env` or run `ahoy gh-token`.

`.env` is gitignored. See the comments in [`.env.example`](.env.example) for
every available setting, and [Development](docs/development.md) for building
the stack.

## Monorepo documentation

- [Development](docs/development.md)
- [FAQs](docs/faqs.md)
- [Testing](docs/testing.md)
- [CI](docs/ci.md)
- [Releasing](docs/releasing.md)
- [Deployment](docs/deployment.md)

## Environments

- [PROD](https://default.civictheme.io) - use this as a reference for the latest stable version
- [DEV](https://defaultdev.civictheme.io)

### Content profiles

- [Corporate](https://nginx-php.content-corporate.civictheme-monorepo-drupal.lagoon.salsa.hosting/)
- [Government](https://nginx-php.content-government.civictheme-monorepo-drupal.lagoon.salsa.hosting/)
- [Higher Education](https://nginx-php.content-highereducation.civictheme-monorepo-drupal.lagoon.salsa.hosting/)

## More about CivicTheme

- [Documentation](https://docs.civictheme.io/)
- [CivicTheme UI kit](https://github.com/civictheme/uikit)
- [CivicTheme Drupal theme](https://www.drupal.org/project/civictheme)
- [Default content for CivicTheme Drupal theme](https://github.com/civictheme/civictheme_content)
- [Admin adjustments for CivicTheme Drupal theme](https://github.com/civictheme/civictheme_admin)
- [GovCMS adjustments for CivicTheme Drupal theme](https://github.com/civictheme/civictheme_govcms)

