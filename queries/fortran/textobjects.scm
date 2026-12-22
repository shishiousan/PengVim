; Author: Shion Shimizu 
; update: 2026-12-22
;
; NOTE: never end a pattern with a quantified capture followed by a trailing
; anchor, e.g. `(_)+ @x .)`: tree-sitter returns no match once 2+ nodes would be
; captured. And `(_)+ @x . [(a) (b)]` is greedy: `(_)+` swallows (a) and stops
; at (b). Use first/last captures (see if_statement) when a body must stop at
; the first of several possible siblings.

; class objects

((program
  (program_statement)
  .
  (_)+ @class.inner
  . 
  (end_program_statement))) @class.outer

(derived_type_definition) @class.outer

(derived_type_definition
  (derived_type_statement)
  .
  (_) @class.inner
  .
  [
   (derived_type_procedures)
   (end_type_statement)
  ])

(derived_type_definition
  (derived_type_statement)
  .
  (_) @class.inner
  (_) @class.inner @_last
  .
  [
   (derived_type_procedures)
   (end_type_statement)
  ]
  (#not-lua-match? @_last "^[Cc][Oo][Nn][Tt][Aa][Ii][Nn][Ss]"))

(derived_type_procedures) @class.outer

(derived_type_procedures
  (contains_statement)
  .
  (_)+ @class.inner)

((module
  (module_statement)
  .
  (_)+ @class.inner
  . 
  (end_module_statement))) @class.outer

((submodule
  (submodule_statement)
  .
  (_)+ @class.inner
  . 
  (end_submodule_statement))) @class.outer

((interface
  (interface_statement)
  .
  (_)+ @class.inner
  . 
  (end_interface_statement))) @class.outer

; function objects

((function
  (function_statement)
  .
  (_)+ @function.inner
  .
  (end_function_statement))) @function.outer

((subroutine
   (subroutine_statement)
   .
   (_)+ @function.inner
   .
   (end_subroutine_statement))) @function.outer
  
((module_procedure
   (module_procedure_statement)
   .
   (_)+ @function.inner
   .
   (end_module_procedure_statement))) @function.outer

; loop objects

((do_loop
  (do_statement)
  . 
  (_)+ @loop.inner
  .
  (end_do_loop_statement))) @loop.outer

; conditional objects

(if_statement) @conditional.outer

; (comment)* skips a trailing `! comment` on the `then` line, which would
; otherwise make a linewise `ic` include the `if (...) then` line.
(if_statement
  "then"
  .
  (comment)*
  .
  (_) @conditional.inner @_first
  .
  [
   (elseif_clause)
   (else_clause)
   (end_if_statement)
  ]
  (#not-lua-match? @_first "^!"))

(if_statement
  "then"
  .
  (comment)*
  .
  (_) @conditional.inner @_first
  (_) @conditional.inner @_last
  .
  [
   (elseif_clause)
   (else_clause)
   (end_if_statement)
  ]
  (#not-lua-match? @_first "^!")
  (#not-lua-match? @_last "^[Ee][Ll][Ss][Ee][%s!]"))

(elseif_clause
  "then"
  (_)+ @conditional.inner)

(else_clause
  (_)+ @conditional.inner)

(select_case_statement) @conditional.outer

(select_case_statement
  (selector)
  .
  (_)+ @conditional.inner
  .
  (end_select_statement))

; first named child is the case selector (or `default`)
(case_statement
  .
  (_)
  .
  (_)+ @conditional.inner)

(select_type_statement) @conditional.outer

(select_type_statement
  (selector)
  .
  (_)+ @conditional.inner
  .
  (end_select_statement))

; first named child is the type guard (or `default`)
(type_statement
  .
  (_)
  .
  (_)+ @conditional.inner)

; block objects

((block_construct
   .
   (_)+ @block.inner
   .
   (end_block_construct_statement))) @block.outer

((associate_statement
   (association_list)
   .
   (_)+ @block.inner
   .
   (end_associate_statement))) @block.outer
