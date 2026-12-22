// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import $ from "jquery"
import "foundation-sites"

$(function () {
  $(document).foundation()

  // Story page: fill the modal with the photo that was clicked.
  $(".gallery").on("click", function () {
    const photo = $(this)
    $("#reveal-image").attr("src", photo.attr("src"))
    $("#reveal-title").text(photo.attr("data-title"))
    $("#reveal-details").text(photo.attr("data-details"))
  })

  // RSVP page: ask how many are coming only when the guest is attending.
  const toggleRsvpDetails = () => {
    $("#hidden").toggle($("#invite_confirmed_true").is(":checked"))
  }
  $("#invite_confirmed_true, #invite_confirmed_false").on("change", toggleRsvpDetails)
  toggleRsvpDetails()
})
