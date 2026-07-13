<?php

defined('BOOTSTRAP') or die('Access denied');

use Tygh\Registry;

/**
 * Adds a safe, storefront-aware notice value before a layout block is rendered.
 *
 * @param array<string, mixed> $block  Block configuration
 * @param array<string, mixed> $block_schema Block schema
 * @param array<string, mixed> $params Runtime render parameters
 */
function fn_demo_storefront_tools_render_block_pre(array &$block, array $block_schema, array $params): void
{
    unset($block_schema, $params);

    if (Registry::get('addons.demo_storefront_tools.show_notice') !== 'Y') {
        return;
    }

    $block['demo_storefront_notice'] = (string) Registry::get(
        'addons.demo_storefront_tools.notice_text'
    );
}
