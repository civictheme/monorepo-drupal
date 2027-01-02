<?php

/**
 * @file
 * CivicTheme Drupal context for Behat testing.
 */

declare(strict_types=1);

use Drupal\filter\Entity\FilterFormat;
use Behat\Gherkin\Node\TableNode;
use Behat\Mink\Driver\Selenium2Driver;
use Behat\Mink\Element\DocumentElement;
use Behat\Mink\Element\NodeElement;
use Behat\Mink\Exception\ElementNotFoundException;
use DrevOps\BehatSteps\Backend\Entity\EntityStub;
use DrevOps\BehatSteps\Backend\Entity\EntityStubInterface;
use DrevOps\BehatSteps\DrupalContext;
use Drupal\Core\Extension\Exception\UnknownExtensionException;
use Drupal\Core\Url;

/**
 * Defines application features from the specific context.
 *
 * @SuppressWarnings("PHPMD.TooManyPublicMethods")
 * @SuppressWarnings("PHPMD.ExcessiveClassComplexity")
 */
class FeatureContext extends DrupalContext {

  use FormMarkupTrait;

  /**
   * Delete the media of a type that match conditions.
   *
   * The media creation step deletes existing matches first and passes every
   * table column as a query condition. Computed fields such as
   * moderation_state and multi-column names such as "field:value" cannot be
   * queried, so existing media is matched on its name alone.
   *
   * @param string $media_type
   *   The media type.
   * @param array<string, mixed> $conditions
   *   Conditions keyed by field names.
   */
  public function mediaDelete(string $media_type, array $conditions): void {
    if (isset($conditions['name'])) {
      $conditions = ['name' => $conditions['name']];
    }

    parent::mediaDelete($media_type, $conditions);
  }

  /**
   * Find a menu by its label.
   *
   * Drupal core and CivicTheme both ship a menu labelled "Footer". Steps name
   * a menu by its label, so the CivicTheme menu wins when both match.
   *
   * @param string $label
   *   The label of the menu.
   *
   * @return \DrevOps\BehatSteps\Backend\Entity\EntityStubInterface|null
   *   The stub of the menu, carrying its 'id', or NULL if not found.
   */
  public function menuFindByLabel(string $label): ?EntityStubInterface {
    foreach ($this->menuLoadMultiple(['label' => $label]) as $id => $menu) {
      if (str_starts_with((string) $id, 'civictheme-')) {
        return $menu;
      }
    }

    return parent::menuFindByLabel($label);
  }

  /**
   * Assert that content is present in an iframe.
   *
   * @Then I see content in iframe with id :id
   */
  public function iSeeContentInIframe(string $id): void {
    $driver = $this->getSession()->getDriver();
    if (!$driver instanceof Selenium2Driver) {
      throw new \RuntimeException('Unsupported driver for this step');
    }

    $index = NULL;

    $iframe_elements = $driver->find('//iframe');
    if (!empty($iframe_elements)) {
      foreach ($iframe_elements as $k => $all_page_iframe_element) {
        if ($all_page_iframe_element->getAttribute('id') == $id) {
          $index = $k;
          break;
        }
      }
    }

    if (is_null($index)) {
      throw new ElementNotFoundException($driver, 'iFrame', $id);
    }

    // @phpstan-ignore-next-line
    $driver->switchToIFrame((int) $index);

    if (!$driver->find('//body')) {
      throw new \Exception(sprintf('The contents of the iFrame with id "%s" was not loaded', $id));
    }

    // Reset frame to the default window.
    $driver->switchToIFrame();
  }

  /**
   * Selects a filter chip.
   *
   * @When I select the filter chip :label
   */
  public function iSelectFilterChip(string $label): void {
    $element = $this->getSession()->getPage();
    $filter_chip = $element->find('named', [
      'radio',
      $label,
    ]);
    if ($filter_chip === NULL) {
      throw new \Exception(sprintf('The filter chip with "%s" was not found on the page %s.', $label, $this->getSession()->getCurrentUrl()));
    }

    $this->clickFilterChip($label, $filter_chip, $element);
  }

  /**
   * Checks a multi-value filter chip.
   *
   * @Given I check the filter chip :label
   */
  public function assertCheckFilterChip(string $label): void {
    $element = $this->getSession()->getPage();
    $filter_chip = $element->find('named', [
      'checkbox',
      $label,
    ]);

    if ($filter_chip === NULL) {
      throw new \Exception(sprintf('The filter chip with "%s" was not found on the page %s.', $label, $this->getSession()->getCurrentUrl()));
    }

    if ($filter_chip->isChecked()) {
      throw new \Exception(sprintf('Cannot check filter chip with "%s" because it already checked on the page %s.', $label, $this->getSession()->getCurrentUrl()));
    }

    $this->clickFilterChip($label, $filter_chip, $element);
  }

  /**
   * Unchecks a multi-value filter chip.
   *
   * @Given I uncheck the filter chip :checkbox
   */
  public function assertUncheckFilterChip(string $label): void {
    $page = $this->getSession()->getPage();
    $filter_chip = $page->find('named', [
      'checkbox',
      $label,
    ]);

    if ($filter_chip === NULL) {
      throw new \Exception(sprintf('The filter chip with "%s" was not found on the page %s.', $label, $this->getSession()->getCurrentUrl()));
    }

    if (!$filter_chip->isChecked()) {
      throw new \Exception(sprintf('Cannot uncheck filter chip with "%s" because it not checked on the page %s.', $label, $this->getSession()->getCurrentUrl()));
    }

    $this->clickFilterChip($label, $filter_chip, $page);
  }

  /**
   * Helper to get the filter chip label element which is then clicked.
   */
  protected function clickFilterChip(string $label, NodeElement $filter_chip, DocumentElement $page): void {
    $filter_chip_id = $filter_chip->getAttribute('id');
    $label_element = $page->find('css', sprintf("label[for='%s']", $filter_chip_id));
    $label_on_page = $label_element->getText();
    if ($label != $label_on_page) {
      throw new \Exception(sprintf("Filter chip with id '%s' has label '%s' instead of '%s' on the page %s", $filter_chip_id, $label_on_page, $label, $this->getSession()->getCurrentUrl()));
    }

    $label_element->click();
  }

  /**
   * Creates paragraphs of the given type with fields for existing entity.
   *
   * Paragraph fields are specified in the same way as for nodeCreate():
   * | field_paragraph_title           | My paragraph title   |
   * | field_paragraph_longtext:value  | My paragraph message |
   * | field_paragraph_longtext:format | full_html            |
   * | ...                             | ...                  |
   *
   * @When :field_name in :bundle :entity_type parent :parent_entity_field in :parent_entity_bundle :parent_entity_type with :parent_entity_field_name of :parent_entity_field_identifer delta :delta has :paragraph_type paragraph:
   *
   * @SuppressWarnings("PHPMD.ExcessiveParameterList")
   */
  public function paragraphsAddToParentEntityWithFields(string $field_name, string $bundle, string $entity_type, string $parent_entity_field, string $parent_entity_bundle, string $parent_entity_type, string $parent_entity_field_name, string $parent_entity_field_identifer, int $delta, string $paragraph_type, TableNode $fields): void {
    // Find the previously created parent entity by its identifying field.
    $parent = $this->paragraphsGetParentEntity(
      $parent_entity_type,
      $parent_entity_bundle,
      $parent_entity_field,
      $parent_entity_field_name,
      $parent_entity_field_identifer,
    );

    $storage = \Drupal::entityTypeManager()->getStorage($parent_entity_type);
    $storage->resetCache();
    $id_key = $this->paragraphsGetIdKey($parent_entity_type);
    /** @var \Drupal\Core\Entity\FieldableEntityInterface|null $parent_loaded */
    $parent_loaded = $storage->load($parent->getValues()[$id_key]);

    $reference_item = $parent_loaded?->get($parent_entity_field)->get($delta);
    if (!$reference_item) {
      throw new \Exception(sprintf('Unable to find entity that matches delta: "%s"', $delta));
    }

    $wrapper = new EntityStub($entity_type, $bundle, ['id' => $reference_item->get('target_id')->getValue()]);

    // Attach a new paragraph, built from the scenario fields, to the wrapper.
    $this->paragraphsAttachFromStubToEntity($wrapper, $field_name, $paragraph_type, $this->paragraphsBuildStub($paragraph_type, $fields->getRowsHash()));
  }

  /**
   * Scroll to an element with ID.
   *
   * @Then /^I scroll to an? element with id "([^"]*)"$/
   */
  public function iScrollToElementWithId(string $id): void {
    $this->getSession()->executeScript("
      var element = document.getElementById('" . $id . "');
      element.scrollIntoView( true );
    ");
  }

  /**
   * Expand all collapsed details elements wrapping an element with ID.
   *
   * Admin themes may render form sections as collapsed "details" elements,
   * which leaves the fields inside without a layout box and unreachable for
   * the browser driver. Expanding is idempotent, so this is safe to use
   * regardless of the initial state of the section.
   *
   * @code
   * When I expand details containing an element with id "edit-path-0-pathauto"
   * @endcode
   *
   * @When /^I expand details containing an? element with id "([^"]*)"$/
   */
  public function iExpandDetailsContainingElementWithId(string $id): void {
    $this->getSession()->executeScript("
      var element = document.getElementById('" . $id . "');
      while (element) {
        element = element.closest('details');
        if (!element) {
          break;
        }
        element.setAttribute('open', 'open');
        element = element.parentElement;
      }
    ");
  }

  /**
   * Fills in form color field with specified id|name|label|value.
   *
   * Example: When I fill color in "#colorpickerHolder" with: "#ffffff"
   *
   * @When /^(?:|I )fill color in "(?P<field>(?:[^"]|\\")*)" with "(?P<value>(?:[^"]|\\")*)"$/
   * @When /^(?:|I )fill color in "(?P<field>(?:[^"]|\\")*)" with:$/
   * @When /^(?:|I )fill color in "(?P<value>(?:[^"]|\\")*)" for "(?P<field>(?:[^"]|\\")*)"$/
   */
  public function fillColorField(string $field, string $value): mixed {
    $js = sprintf(
      'jQuery("%s").val("%s").change();',
      $field,
      $value
    );

    return $this->getSession()->evaluateScript($js);
  }

  /**
   * Asserts that a color field has a value.
   *
   * @Then /^color field "(?P<field>(?:[^"]|\\")*)" value is "(?P<value>(?:[^"]|\\")*)"$/
   */
  public function assertColorFieldHasValue(string $field, string $value): void {
    $js = sprintf('jQuery("%s").val();', $field);

    $actual = $this->getSession()->evaluateScript($js);

    if ($actual != $value) {
      throw new \Exception(sprintf('Color field "%s" expected a value "%s" but has a value "%s".', $field, $value, $actual));
    }
  }

  /**
   * Install a theme with provided name.
   *
   * @When I install :name theme
   */
  public function installTheme(string $name): void {
    \Drupal::service('theme_installer')->install([$name]);
  }

  /**
   * Uninstall a theme with provided name.
   *
   * @When I uninstall :name theme
   */
  public function uninstallTheme(string $name): void {
    try {
      \Drupal::service('theme_installer')->uninstall([$name]);
    }
    catch (UnknownExtensionException) {
      print sprintf('The "%s" theme is not installed.', $name);
    }
  }

  /**
   * Set theme as default.
   *
   * @When I set :name theme as default
   */
  public function setThemeAsDefault(string $name): void {
    \Drupal::service('config.factory')->getEditable('system.theme')
      ->set('default', $name)
      ->save();
  }

  /**
   * Set a setting of the current theme.
   *
   * The default theme differs between jobs (CivicTheme itself or a generated
   * sub-theme), and a sub-theme's own settings shadow the base theme's, so
   * tests must write to the current theme's settings rather than hardcode
   * 'civictheme_starter.settings'.
   *
   * @When I set the current theme setting :key to :value
   *
   * @SuppressWarnings("PHPMD.StaticAccess")
   */
  public function themeSetCurrentThemeSetting(string $key, string $value): void {
    $theme = \Drupal::theme()->getActiveTheme()->getName();
    \Drupal::service('config.factory')
      ->getEditable($theme . '.settings')
      ->set($key, is_numeric($value) ? (int) $value : $value)
      ->save();
  }

  /**
   * Visit a settings page of the theme.
   *
   * @When I visit :name theme settings page
   *
   * @SuppressWarnings("PHPMD.StaticAccess")
   */
  public function themeVisitSettings(?string $name = NULL): void {
    if (!$name || $name === 'current') {
      $name = \Drupal::theme()->getActiveTheme()->getName();
    }

    if (!\Drupal::service('theme_handler')->themeExists($name)) {
      throw new \RuntimeException(sprintf('Theme %s does not exist.', $name));
    }

    $url = Url::fromRoute('system.theme_settings_theme', ['theme' => $name]);

    $this->visitPath($url->toString());
  }

  /**
   * Set value for WYSIWYG field.
   *
   * If used with Selenium driver, it will try to find associated WYSIWYG and
   * fill it in. If used with webdriver - it will fill in the field as normal.
   *
   * @When /^(?:|I )fill in WYSIWYG "(?P<field>(?:[^"]|\\")*)" with "(?P<value>(?:[^"]|\\")*)"$/
   */
  public function wysiwygFillField(string $field, string $value): void {
    $field = $this->fixStepArgument($field);
    $value = $this->fixStepArgument($value);

    // Convert ot hyphenated machine name.
    $field = str_replace('_', '-', $field);

    $this->getSession()
      ->executeScript(
        "
        const domEditableElement = document.querySelector(\"div.form-item--{$field}-0-value .ck-editor__editable\");
        if (domEditableElement.ckeditorInstance) {
          const editorInstance = domEditableElement.ckeditorInstance;
          if (editorInstance) {
            editorInstance.setData(\"{$value}\");
          } else {
            throw new Exception('Could not get the editor instance');
          }
        } else {
          throw new Exception('Could not find the element');
        }
        ");
  }

  /**
   * Returns fixed step argument (with \\" replaced back to ").
   *
   * @param string $argument
   *   Argument to update.
   *
   * @return string
   *   Modified step argument.
   */
  protected function fixStepArgument($argument): string {
    return str_replace('\\"', '"', $argument);
  }

  /**
   * Add optout to theme settings.
   *
   * @When I add :optout optout to theme settings
   */
  public function addThemeOptout(string $optout): void {
    $theme_name = \Drupal::theme()->getActiveTheme()->getName();
    $theme_settings = \Drupal::service('config.factory')->getEditable($theme_name . '.settings');
    $optouts = $theme_settings->get('optouts') ?? [];

    if (!in_array($optout, $optouts)) {
      $optouts[] = $optout;
      $theme_settings->set('optouts', $optouts)->save();
    }
  }

  /**
   * Remove optout from theme settings.
   *
   * @When I remove :optout optout from theme settings
   */
  public function removeThemeOptout(string $optout): void {
    $theme_name = \Drupal::theme()->getActiveTheme()->getName();
    $theme_settings = \Drupal::service('config.factory')->getEditable($theme_name . '.settings');
    $optouts = $theme_settings->get('optouts') ?? [];

    if (in_array($optout, $optouts)) {
      $optouts = array_values(array_diff($optouts, [$optout]));
      $theme_settings->set('optouts', $optouts)->save();
    }
  }

  /**
   * Disable filter on text format.
   *
   * @When I disable :filter filter on :text_format
   *
   * @SuppressWarnings("PHPMD.StaticAccess")
   */
  public function disableFilterOnTextFormat(string $filter, string $text_format): void {
    $format = FilterFormat::load($text_format);
    if (!$format instanceof FilterFormat) {
      throw new \Exception(sprintf('Text format "%s" not found', $text_format));
    }

    $format->setFilterConfig($filter, ['status' => FALSE]);
    $format->save();
  }

  /**
   * Enable filter on text format.
   *
   * @When I enable :filter filter on :text_format
   *
   * @SuppressWarnings("PHPMD.StaticAccess")
   */
  public function enableFilterOnTextFormat(string $filter, string $text_format): void {
    $format = FilterFormat::load($text_format);
    if (!$format instanceof FilterFormat) {
      throw new \Exception(sprintf('Text format "%s" not found', $text_format));
    }

    $format->setFilterConfig($filter, ['status' => TRUE]);
    $format->save();
  }

}
