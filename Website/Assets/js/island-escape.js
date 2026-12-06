/* ============================================================
   Island Escape Adventures - island-escape.js
   All client-side behaviour is written with jQuery 3.7
   (assignment requirement: meaningful use of jQuery).
   ============================================================ */

$(function () {

    // 1. Navbar drop-shadow once the page is scrolled
    var $nav = $('#mainNav');
    $(window).on('scroll', function () {
        $nav.toggleClass('iea-scrolled', $(this).scrollTop() > 10);
    });

    // 2. Back-to-top button
    var $top = $('#btnBackTop');
    $(window).on('scroll', function () {
        $(this).scrollTop() > 400 ? $top.fadeIn(150) : $top.fadeOut(150);
    });
    $top.on('click', function () {
        $('html, body').animate({ scrollTop: 0 }, 350);
    });

    // 3. Live search filter on the Packages page
    //    Typing in #txtLiveFilter hides cards whose text does not match.
    $('#txtLiveFilter').on('keyup', function () {
        var term = $(this).val().toLowerCase();
        var visible = 0;
        $('.iea-filterable').each(function () {
            var match = $(this).text().toLowerCase().indexOf(term) > -1;
            $(this).toggle(match);
            if (match) visible++;
        });
        $('#noFilterResults').toggle(visible === 0);
    });

    // 4. Cart quantity steppers (+ / -) update the textbox client-side;
    //    the server recalculates on "Update cart" postback.
    $(document).on('click', '.iea-qty-plus, .iea-qty-minus', function (e) {
        e.preventDefault();
        var $input = $(this).closest('.iea-qty-group').find('input');
        var val = parseInt($input.val(), 10) || 1;
        if ($(this).hasClass('iea-qty-plus') && val < 20) val++;
        if ($(this).hasClass('iea-qty-minus') && val > 1) val--;
        $input.val(val).trigger('change');
    });

    // 5. Live character counter for the contact form message box
    var $msg = $('.iea-count-me');
    if ($msg.length) {
        var max = parseInt($msg.attr('maxlength'), 10) || 1000;
        var update = function () {
            $('#msgCounter').text($msg.val().length + ' / ' + max + ' characters');
        };
        $msg.on('input', update);
        update();
    }

    // 6. Confirmation dialog for every destructive admin action
    $(document).on('click', '.iea-confirm', function () {
        var what = $(this).data('confirm') || 'Are you sure?';
        return window.confirm(what);
    });

    // 7. Auto-dismiss success alerts after 4 seconds
    setTimeout(function () {
        $('.alert-success.iea-autohide').fadeOut(400);
    }, 4000);

});
