(function () {
  'use strict';
  var toggle = document.querySelector('.fb-mobile-toggle');
  var nav = document.getElementById('fb-primary-nav');
  if (!toggle || !nav) return;
  toggle.addEventListener('click', function () {
    var expanded = toggle.getAttribute('aria-expanded') === 'true';
    toggle.setAttribute('aria-expanded', String(!expanded));
    nav.classList.toggle('is-open', !expanded);
  });
})();
