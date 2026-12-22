# Foundation 6.9's SCSS is vendored (vendor/stylesheets/foundation: scss/ and _vendor/ from the foundation-sites npm
# package), since the foundation-rails gem needs the deprecated sassc.
#
# Foundation is configured by setting variables before importing it, which works only with Sass's @import, so the
# import deprecation is silenced. --quiet-deps silences the warnings from inside the vendored files.
Rails.application.config.dartsass.build_options |= [
  "--load-path=vendor/stylesheets/foundation/scss",
  "--quiet-deps",
  "--silence-deprecation=import"
]
