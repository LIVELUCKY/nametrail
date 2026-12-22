;; R for nametrail (grammar: tree-sitter-r). The upstream tags cover functions and calls; these add
;; top-level values and attached packages.

(program (binary_operator lhs: (identifier) @name operator: ["<-" "="]) @definition.variable)
(binary_operator
  lhs: (identifier) @name
  operator: ["<-" "="]
  rhs: (function_definition) @_function) @definition.function
(call
  function: (identifier) @_attach
  arguments: (arguments . (argument value: (identifier) @name))
  (#any-of? @_attach "library" "require" "requireNamespace")) @reference.import
