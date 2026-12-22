;; CMake for nametrail (grammar: tree-sitter-cmake). Command names are case-insensitive.

(function_def (function_command (argument_list . (argument) @name))) @definition.function
(macro_def (macro_command (argument_list . (argument) @name))) @definition.function
(normal_command
  (identifier) @_command
  (argument_list . (argument (unquoted_argument) @name))
  (#match? @_command "(?i)^(set|option)$")) @definition.variable
(normal_command
  (identifier) @_command
  (argument_list . (argument (unquoted_argument) @name))
  (#match? @_command "(?i)^add_(executable|library|custom_target)$")
  (#not-match? @name "[$]")) @definition.target

(normal_command (identifier) @name) @reference.call
(normal_command
  (identifier) @_command
  (argument_list (argument (unquoted_argument) @name))
  (#match? @_command "(?i)^(target_link_libraries|add_dependencies)$")
  (#not-match? @name "[$]|^(PUBLIC|PRIVATE|INTERFACE)$")) @reference.target
(normal_var (variable) @name) @reference.variable
