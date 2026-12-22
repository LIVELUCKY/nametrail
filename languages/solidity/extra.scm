;; Solidity for nametrail (grammar: tree-sitter-solidity).

(contract_declaration name: (identifier) @name) @definition.contract
(contract_declaration
  name: (identifier) @name
  (inheritance_specifier ancestor: (user_defined_type) @supertype)) @definition.any
(interface_declaration name: (identifier) @name) @definition.interface
(interface_declaration
  name: (identifier) @name
  (inheritance_specifier ancestor: (user_defined_type) @supertype)) @definition.any
(library_declaration name: (identifier) @name) @definition.library
(function_definition name: (identifier) @name) @definition.function
(modifier_definition name: (identifier) @name) @definition.modifier
(struct_declaration name: (identifier) @name) @definition.struct
(enum_declaration name: (identifier) @name) @definition.enum
(event_definition name: (identifier) @name) @definition.event
(error_declaration name: (identifier) @name) @definition.error
(state_variable_declaration name: (identifier) @name) @definition.property

(call_expression function: (expression (identifier) @name)) @reference.call
(call_expression function: (expression (member_expression property: (identifier) @name))) @reference.call
(emit_statement name: (expression (identifier) @name)) @reference.call
(modifier_invocation (identifier) @name) @reference.call
(user_defined_type (identifier) @name .) @reference.type
