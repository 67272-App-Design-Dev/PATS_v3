// Configure your import map in config/importmap.rb.
// Read more: https://github.com/rails/importmap-rails

import "jquery"
import "jquery_ujs"
import "vue_components"
import "vue_dosages"
import "active"

// Sticky footer js
$(window).bind("load", function () {
  var footer = $("#footer");
  var pos = footer.position();
  var height = $(window).height();
  height = height - pos.top;
  height = height - footer.height();
  if (height > 0) {
    footer.css({
      'margin-top': height + 'px'
    });
  }
});

// Flash fade
$(function() {
  $('.alert-box').fadeIn('normal', function() {
    $(this).delay(3700).fadeOut();
  });
});

// Carousel function
$(document).ready(function(){
  $('.carousel').carousel();
});

// Search submit on enter
$(document).ready(function() {
  function submitForm() {
    document.getElementById("search").submit();
  }
  document.onkeydown = function () {
    if (window.event.keyCode == '13') {
      submitForm();
    }
  }
});
