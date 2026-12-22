;; PowerShell for nametrail (grammar: tree-sitter-powershell).

(function_statement (function_name) @name) @definition.function
(class_statement . (simple_name) @name) @definition.class
(class_statement . (simple_name) @name (simple_name) @supertype) @definition.any
(class_method_definition (simple_name) @name) @definition.method
(enum_statement (simple_name) @name) @definition.enum
(enum_member (simple_name) @name) @definition.constant
(command command_name: (command_name) @name) @reference.call
