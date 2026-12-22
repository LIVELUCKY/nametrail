;; Nix for nametrail (grammar: tree-sitter-nix). The upstream tags cover functions; these add every
;; other binding, named by its whole path (`services.web.enable`), and all calls.

(binding attrpath: (attrpath) @name) @definition.property
(binding attrpath: (attrpath) @name expression: (function_expression) @_function) @definition.function
(apply_expression function: (variable_expression name: (identifier) @name)) @reference.call
(apply_expression
  function: (select_expression attrpath: (attrpath attr: (identifier) @name .))) @reference.call
