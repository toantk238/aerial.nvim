; Types
(class_declaration
  "interface"
  (type_identifier) @name
  (#set! "kind" "Interface")) @symbol

(class_declaration
  "enum"
  (type_identifier) @name
  (#set! "kind" "Enum")) @symbol

(class_declaration
  (type_identifier) @name
  (#set! "kind" "Class")) @symbol

(object_declaration
  (type_identifier) @name
  (#set! "kind" "Class")) @symbol

; The name is optional. The extension names anonymous ones "Companion"
(companion_object
  (type_identifier)? @name
  (#set! "kind" "Class")) @symbol

(type_alias
  (type_identifier) @name
  (#set! "kind" "Interface")) @symbol

(enum_entry
  (simple_identifier) @name
  (#set! "kind" "EnumMember")) @symbol

; Constructors
(secondary_constructor
  "constructor" @name
  (#set! "kind" "Constructor")) @symbol

(anonymous_initializer
  "init" @name
  (#set! "kind" "Constructor")) @symbol

; Functions. The extension prefixes the name with @receiver for extension functions
(class_body
  (function_declaration
    (receiver_type)? @receiver
    (simple_identifier) @name
    (#set! "kind" "Method")) @symbol)

(enum_class_body
  (function_declaration
    (receiver_type)? @receiver
    (simple_identifier) @name
    (#set! "kind" "Method")) @symbol)

(function_declaration
  (receiver_type)? @receiver
  (simple_identifier) @name
  (#set! "kind" "Function")) @symbol

; Properties
; The const patterns have to share a root with the non-const ones below to match first
(source_file
  (property_declaration
    (modifiers
      (property_modifier
        "const"))
    (variable_declaration
      (simple_identifier) @name)
    (#set! "kind" "Constant")) @symbol)

(class_body
  (property_declaration
    (modifiers
      (property_modifier
        "const"))
    (variable_declaration
      (simple_identifier) @name)
    (#set! "kind" "Constant")) @symbol)

(class_body
  (property_declaration
    (variable_declaration
      (simple_identifier) @name)
    (#set! "kind" "Property")) @symbol)

(enum_class_body
  (property_declaration
    (variable_declaration
      (simple_identifier) @name)
    (#set! "kind" "Property")) @symbol)

(source_file
  (property_declaration
    (variable_declaration
      (simple_identifier) @name)
    (#set! "kind" "Variable")) @symbol)

; Properties declared in the primary constructor
(class_parameter
  (binding_pattern_kind)
  (simple_identifier) @name
  (#set! "kind" "Property")) @symbol

; Gradle Kotlin DSL (*.kts only, see the extension): calls with a trailing lambda,
; e.g. android { ... } or tasks.register<Copy>("name") { ... }
; The extension also turns `val foo by tasks.registering { ... }` into a Module
(call_expression
  .
  (_) @name
  (call_suffix
    (annotated_lambda) @lambda)
  (#set! "kind" "Module")
  (#set! "dsl" "true")) @symbol
