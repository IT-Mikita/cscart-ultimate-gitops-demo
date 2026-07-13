(function (_, $) {
    $(_.doc).on('click', '.demo-storefront-notice', function () {
        $(this).attr('data-demo-checked', 'true');
    });
}(Tygh, Tygh.$));
