# Pin npm packages by running ./bin/importmap

pin "application"
pin "foundation-sites" # @6.9.0
# jQuery is vendored by hand from the npm package's dist-module/jquery.module.min.js: jspm's build imports a shared
# chunk that `bin/importmap pin` doesn't download. To update it, copy that file from the new version's tarball
# rather than re-pinning.
pin "jquery" # @4.1.0
