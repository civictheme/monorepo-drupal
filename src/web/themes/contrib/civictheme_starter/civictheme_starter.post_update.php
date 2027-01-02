<?php

/**
 * @file
 * Post-updates for CivicTheme.
 */

declare(strict_types=1);

/**
 * Removes the colour settings, which the theme no longer reads.
 *
 * Colours are defined in the theme's tokens/color.json and compiled into the
 * variables stylesheet by `npm run dist`.
 */
function civictheme_starter_post_update_remove_color_settings(): string {
  $config = \Drupal::configFactory()->getEditable('civictheme_starter.settings');
  if ($config->isNew() || $config->get('colors') === NULL) {
    return (string) t('No colour settings were stored.');
  }
  $config->clear('colors')->save();

  return (string) t('Removed the stored colour settings.');
}
