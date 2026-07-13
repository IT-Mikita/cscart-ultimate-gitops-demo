{if $block.demo_storefront_notice}
    <div class="demo-storefront-notice" role="status" data-ca-demo-notice>
        <span>{$block.demo_storefront_notice|escape}</span>
        <button
            class="demo-storefront-notice__close"
            type="button"
            aria-label="{__("close")|escape}"
            data-ca-demo-notice-close
        >&times;</button>
    </div>
{/if}
