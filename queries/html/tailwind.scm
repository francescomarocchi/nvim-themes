; Static Tailwind class lists in HTML templates (also used by injected HTML).
(attribute
  (attribute_name) @_name
  (#eq? @_name "class")
  (quoted_attribute_value
    (attribute_value) @tailwind))
