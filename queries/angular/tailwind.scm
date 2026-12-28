; Static Tailwind class lists inside Angular templates (external or injected).
(attribute
  (attribute_name) @_name
  (#eq? @_name "class")
  (quoted_attribute_value
    (attribute_value) @tailwind))
