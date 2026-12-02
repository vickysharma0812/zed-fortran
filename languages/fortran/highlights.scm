; Port of the kak/Helix Fortran highlights ($config/kak/tree-sitter/queries/fortran)
; to Zed's capture names.
;
; Precedence: Helix/kak take the FIRST matching pattern, Zed takes the LAST one
; for the same node. So this file runs in the reverse order of the kak file:
; generic captures first, specific ones last.
;
; Capture mapping (kak -> Zed): @namespace -> @type, @constant.numeric ->
; @number, @variable.builtin -> @variable.special (@boolean for literals),
; @keyword.control.* / @keyword.operator -> @keyword, @function.call ->
; @function. The kak trick `"end" @number` is not needed: "end" is left
; uncaptured, so it takes the colour of its end_*_statement.

(identifier) @variable
(module_name) @variable

; Whole statements: fallback colour for tokens that have no capture of their own.
[
 (module_procedure_statement)
 (end_module_procedure_statement)
 (submodule_statement)
 (end_submodule_statement)
 (function_statement)
 (end_function_statement)
 (subroutine_statement)
 (end_subroutine_statement)
 (module_statement)
 (end_module_statement)
 (program_statement)
 (end_program_statement)
 (interface_statement)
 (end_interface_statement)
 (end_do_loop_statement)
 (end_if_statement)
 (end_select_statement)
] @keyword

(end_type_statement) @type

(string_literal) @string
(number_literal) @number
(boolean_literal) @boolean
(comment) @comment

[
 "#define"
 "#elif"
 "#else"
 "#endif"
 "#if"
 "#ifdef"
 "#ifndef"
 "#include"
] @preproc

[
 (intrinsic_type)
 "allocatable"
 "attributes"
 "device"
 "dimension"
 "endtype"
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
 "generic"
 "value"
] @type

[
 "contains"
 "private"
 "public"
] @variable.special

[
 (none)
 "implicit"
] @attribute

[
 (default)
 (procedure_qualifier)
 "abstract"
 "bind"
 "call"
 "class"
 "continue"
 "cycle"
 "endenum"
 "endfunction"
 "endinterface"
 "endmodule"
 "endprocedure"
 "endprogram"
 "endsubmodule"
 "endsubroutine"
 "enum"
 "enumerator"
 "equivalence"
 "exit"
 "extends"
 "format"
 "function"
 "goto"
 "include"
 "interface"
 "intrinsic"
 "non_intrinsic"
 "module"
 "namelist"
 "only"
 "parameter"
 "print"
 "procedure"
 "program"
 "read"
 "stop"
 "submodule"
 "subroutine"
 "use"
 "write"
 "return"
] @keyword

; conditionals
[
 "else"
 "elseif"
 "elsewhere"
 "endif"
 "endwhere"
 "if"
 "then"
 "where"
 "select"
 "case"
] @keyword

; loops
[
 "do"
 "enddo"
 "forall"
 "while"
] @keyword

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
] @operator

[
 ".and."
 ".or."
 ".lt."
 ".gt."
 ".ge."
 ".le."
 ".eq."
 ".eqv."
 ".neqv."
 ".ne."
 ".not."
] @keyword

[
 "("
 ")"
 "["
 "]"
 "<<<"
 ">>>"
] @punctuation.bracket

[
 "::"
 ","
 "%"
] @punctuation.delimiter

"&" @punctuation.special

(parameters
  (identifier) @variable.parameter)

(program_statement
  (name) @type)

(module_statement
  (name) @type)

(submodule_statement
  (module_name) @variable (name) @type)

(function_statement
  (name) @function)

(subroutine_statement
  (name) @function)

(module_procedure_statement
  (name) @function)

(interface_statement
  (name) @variable)

(end_program_statement
  (name) @type)

(end_module_statement
  (name) @type)

(end_submodule_statement
  (name) @type)

(end_function_statement
  (name) @function)

(end_subroutine_statement
  (name) @function)

(end_module_procedure_statement
  (name) @function)

(end_interface_statement
  (name) @variable)

(derived_type_statement
  (type_name) @type)

(end_type_statement
  (name) @type)

(subroutine_call
  (identifier) @function)

(keyword_argument
  name: (identifier) @keyword)

(derived_type_member_expression
  (type_member) @function)

(call_expression
  (identifier) @function)

; select type / select case: the generic lists above give "type" @type and
; "class"/(default) @keyword; these context patterns come last so they win and
; the whole construct is coloured as one conditional.
(select_type_statement ["select" "type"] @keyword)
(select_rank_statement ["select" "rank"] @keyword)
(type_statement ["type" "class" "is" (default)] @keyword)
(case_statement ["case" (default)] @keyword)
