; extends

; nvim-treesitter's ecma injections already inject the angular parser into
; @Component template literals:
;   @Component({ template: `<section>...</section>` })
; Extend the same highlighting to short inline templates written as ordinary
; single-line string literals:
;   @Component({ template: '<div>{{ title }}</div>' })
(decorator
  (call_expression
    function: (identifier) @_component
    arguments: (arguments
      (object
        (pair
          key: (property_identifier) @_key
          value: (string
            (string_fragment) @injection.content))))
    (#eq? @_component "Component")
    (#eq? @_key "template")
    (#set! injection.language "angular")))
