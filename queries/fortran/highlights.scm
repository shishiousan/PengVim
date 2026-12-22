(identifier) @variable
(string_literal) @string
(number_literal) @number
; kind suffix (1.0_DFP, 10_I4B): an identifier inside the literal, which the
; (identifier) @variable pattern above would otherwise color as a variable
(number_literal (identifier) @number)
(comment) @comment
"%" @number
"null" @function

[
 (intrinsic_type)
 "allocatable"
 "attributes"
 "device"
 "dimension"
 "global"
 "grid_global"
 "host"
 "import"
 "in"
 "inout"
 "intent"
 "optional"
 "out"
 "pointer"
 "type"
 "value"
 "generic"
 ] @type

; Access / scoping keywords. Custom capture, colored in the colorscheme setup
; (lua/plugins/editor/colorschemes.lua); falls back to @keyword elsewhere.
[
 "contains"
 "private"
 "public"
 ] @keyword.access

[
 "abstract"
 "extends"
 "deferred"
 "non_overridable"
 ] @keyword.import

[
 (none)
 "implicit"
 "pass"
 ] @attribute

[
 "endfunction"
 "endprogram"
 "endsubroutine"
 "function"
 "procedure"
 "subroutine"
 "result"
 ] @keyword.function

[
  "module"
  "endmodule"
  "submodule"
  "endsubmodule"
  "bind"
  "call"
  "class"
  "continue"
  "cycle"
  "enumerator"
  "equivalence"
  "exit"
  "format"
  "goto"
  "include"
  "interface"
  "endinterface"
  "only"
  "parameter"
  "procedure"
  "endprocedure"
  "print"
  "program"
  "endprogram"
  "read"
  "return"
  "stop"
  "use"
  "write"
  "enum"
  "endenum"
  "allocate"
  "deallocate"
  "nullify"
  "associate"
  "endassociate"
  "block"
  "endblock"
  "concurrent"
  "error"
  (default)
  (procedure_qualifier)
  (end_module_procedure_statement) 
  (end_submodule_statement) 
  (end_module_statement) 
  (end_subroutine_statement) 
  (end_interface_statement) 
  (end_function_statement) 
  (end_do_loop_statement) 
  (end_if_statement)
  (end_select_statement)
  (end_program_statement)
  (end_type_statement)
  "endtype"
  (end_associate_statement)
  (end_block_construct_statement)
  (end_where_statement)
  (end_forall_statement)
] @keyword

"return" @keyword.return

[
 "else"
 "elseif"
 "elsewhere"
 "endif"
 "endwhere"
 "if"
 "then"
 "where"
  "selectcase"
  "case"
  "select"
  "endselect"
  "selecttype"
  "classis"
  "typeis"
  "is"
 ] @keyword.conditional

; `type is (...)` / `class is (...)` / `class default` and `select type`:
; "type"/"class" are generic tokens captured above as @type/@keyword
(type_statement ["type" "class"] @keyword.conditional)
(select_type_statement "type" @keyword.conditional)

; `end type`: keyword like the other end statements, so the name stands out
(end_type_statement "type" @keyword)

[
 "do"
 "enddo"
 "forall"
 "while"
 ] @keyword.repeat

[
 "*"
 "+"
 "-"
 "/"
 "="
 "<"
 ">"
 "<="
 ">="
 "=="
 "/="
 "//"
 "=>"
 ] @operator

; Dotted operators (.and. .not. .eq. ...). Matched by position/field instead of
; token name: the names changed between parser revisions ("\\.and\\." -> ".and."),
; and PengVim and PengVim-lite can be on different revisions.
; The `. _` (first child, for unary .not.) pattern also hits named nodes, e.g. a
; leading `.true.` or a nested `.not. a`, so require the whole text to be one
; `.word.`. Colored @boolean (like .true./.false.) on purpose.
((logical_expression operator: _ @boolean) (#lua-match? @boolean "^%.[%a_]+%.$"))
((logical_expression . _ @boolean) (#lua-match? @boolean "^%.[%a_]+%.$"))
((relational_expression operator: _ @boolean) (#lua-match? @boolean "^%.[%a_]+%.$"))
(boolean_literal) @boolean

;; Brackets
[
 "("
 ")"
 "["
 "]"
 "<<<"
 ">>>"
 ] @punctuation.bracket

;; Delimiter
[
 "::"
 ","
 ] @punctuation.delimiter

; Preprocessor. Capture the directive tokens only: capturing the whole
; (preproc_ifdef) node paints every token inside #ifdef ... #endif that has no
; capture of its own.
[
 "#if"
 "#ifdef"
 "#ifndef"
 "#elif"
 "#elifdef"
 "#else"
 "#endif"
 "#include"
 "#define"
 (preproc_directive)
 ] @punctuation.delimiter


(function_statement
  (name) @function)

(end_function_statement
  (name) @function)

(subroutine_statement
  (name) @function)

(module_procedure_statement
  (name) @function)

(end_subroutine_statement
  (name) @function)

(end_module_procedure_statement
  (name) @function)

(subroutine_call
  (identifier) @function)

; named argument: foo(x, key=1)
(keyword_argument
  name: (identifier) @variable.parameter)

(derived_type_member_expression
  (type_member) @property)

; type-bound procedure call: call obj%sub%method(...) -> color `method` like a call
(subroutine_call
  (derived_type_member_expression
    (type_member) @function.method.call .))

(parameters
  (identifier) @module)

(program_statement
  (name) @module)

(end_program_statement
  (name) @module)

(module_statement
  (name) @module)

(end_module_statement
  (name) @module)

(submodule_statement
  (module_name) (name) @module)

(end_submodule_statement
  (name) @module)

(interface_statement
  (name) @module)

(end_interface_statement
  (name) @module)

(derived_type_statement 
  (type_name) @module)

(end_type_statement
  (name) @module)

(preproc_ifdef
  (identifier) @punctuation.delimiter)
