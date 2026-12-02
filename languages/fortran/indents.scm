; Zed indents: @indent opens a range, @end closes it at the start of the
; captured node, @outdent closes the innermost range at the captured node.
;
; Style follows fprettier with indent_mod = false (EASIFEM): module, submodule,
; program and MODULE PROCEDURE bodies are not indented; CONTAINS, CASE,
; TYPE IS / CLASS IS, ELSE and ELSE IF line up with their opening statement.

; procedures
(function (end_function_statement) @end) @indent
(subroutine (end_subroutine_statement) @end) @indent

; interface blocks
(interface (end_interface_statement) @end) @indent

; derived types: body indented, CONTAINS back at the TYPE level
(derived_type_definition (end_type_statement) @end) @indent
(derived_type_definition (derived_type_procedures) @outdent)
(derived_type_procedures) @indent

(enum (end_enum_statement) @end) @indent

; if / else if / else
(if_statement (end_if_statement) @end) @indent
(if_statement (elseif_clause) @outdent)
(if_statement (else_clause) @outdent)
(elseif_clause) @indent
(else_clause) @indent

; do loops
(do_loop (end_do_loop_statement) @end) @indent

; select case / type / rank: CASE lines at the SELECT level
(select_case_statement (end_select_statement) @end) @indent
(select_case_statement (case_statement) @outdent)
(case_statement) @indent

(select_type_statement (end_select_statement) @end) @indent
(select_type_statement (type_statement) @outdent)
(type_statement) @indent

(select_rank_statement (end_select_statement) @end) @indent
(select_rank_statement (rank_statement) @outdent)
(rank_statement) @indent

; other blocks
(where_statement (end_where_statement) @end) @indent
(forall_statement (end_forall_statement) @end) @indent
(block_construct (end_block_construct_statement) @end) @indent
(associate_statement (end_associate_statement) @end) @indent

; continuation inside brackets
(_ "(" ")" @end) @indent
(_ "[" "]" @end) @indent
