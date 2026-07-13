(function (_, $) {
    var storageKey = 'demo_storefront_notice_hidden';

    $.ceEvent('on', 'ce.commoninit', function (context) {
        if (window.sessionStorage.getItem(storageKey) === 'true') {
            $('[data-ca-demo-notice]', context).hide();
        }
    });

    $(_.doc).on('click', '[data-ca-demo-notice-close]', function () {
        window.sessionStorage.setItem(storageKey, 'true');
        $(this).closest('[data-ca-demo-notice]').slideUp(150);
    });
}(Tygh, Tygh.$));
