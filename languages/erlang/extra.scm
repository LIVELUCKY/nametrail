;; Erlang for nametrail (grammar: tree-sitter-erlang). The grammar has one declaration per clause, so
;; a function with several clauses is listed once for each.

(module_attribute name: (atom) @name) @definition.module
(fun_decl clause: (function_clause name: (atom) @name)) @definition.function
(record_decl name: (atom) @name) @definition.record
(type_alias name: (type_name name: (atom) @name)) @definition.type
(pp_define lhs: (macro_lhs name: (_) @name)) @definition.constant

(behaviour_attribute name: (atom) @name) @reference.behaviour
(call expr: (atom) @name) @reference.call
(internal_fun fun: (atom) @name) @reference.call
