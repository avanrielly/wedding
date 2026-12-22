# Pin npm packages by running ./bin/importmap

pin "application"
pin "foundation-sites" # @6.9.0
# jQuery stays on 3.x: Foundation 6.9 (its last release) calls .sort() on jQuery objects, which jQuery 4 removed, and
# that breaks the focus handling of its modals and menus.
pin "jquery" # @3.7.1
