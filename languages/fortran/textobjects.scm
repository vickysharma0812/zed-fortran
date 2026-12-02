; Zed textobjects (Vim mode). Zed knows only @function.*, @class.* and
; @comment.*; the Helix-only objects (entry, test, parameter, and comment used
; for conditionals) are dropped.

; class objects: program units, derived types, interfaces

((program
  (program_statement)
  .
  (_)* @class.inside
  .
  (end_program_statement))) @class.around

((module
  (module_statement)
  .
  (_)* @class.inside
  .
  (end_module_statement))) @class.around

((submodule
  (submodule_statement)
  .
  (_)* @class.inside
  .
  (end_submodule_statement))) @class.around

((derived_type_definition
  (derived_type_statement)
  .
  (_)* @class.inside
  .
  (end_type_statement))) @class.around

((interface
  (interface_statement)
  .
  (_)* @class.inside
  .
  (end_interface_statement))) @class.around

; function objects

((module_procedure
  (module_procedure_statement)
  .
  (_)* @function.inside
  .
  (end_module_procedure_statement))) @function.around

((function
  (function_statement)
  .
  (_)* @function.inside
  .
  (end_function_statement))) @function.around

((subroutine
  (subroutine_statement)
  .
  (_)* @function.inside
  .
  (end_subroutine_statement))) @function.around

; comments

(comment)+ @comment.around
