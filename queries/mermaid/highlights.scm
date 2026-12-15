; Override of nvim-treesitter's mermaid highlights, generated from upstream.
; Every pattern is guarded with (#mermaid-clean-row? ...), defined in
; lua/config/mermaid.lua (error rows get a pattern-based fallback there),
; so tree-sitter never highlights rows that contain a parse error,
; because tree-sitter-mermaid fails on edge labels like -->|"Foo()"| and then
; paints keyword fragments inside words.
; Regenerate: nvim --headless -l scripts/gen-mermaid-highlights.lua
; adapted from https://github.com/monaqa/tree-sitter-mermaid
([
  "sequenceDiagram"
  "classDiagram"
  "classDiagram-v2"
  "stateDiagram"
  "stateDiagram-v2"
  "gantt"
  "pie"
  "flowchart"
  "erdiagram"
  "participant"
  "as"
  "activate"
  "deactivate"
  "note "
  "over"
  "link"
  "links"
  ; "left of"
  ; "right of"
  "properties"
  "details"
  "title"
  "loop"
  "rect"
  "opt"
  "alt"
  "else"
  "par"
  "and"
  "end"
  (sequence_stmt_autonumber)
  (note_placement_left)
  (note_placement_right)
  "class"
  "state "
  "dateformat"
  "inclusiveenddates"
  "topaxis"
  "axisformat"
  "includes"
  "excludes"
  "todaymarker"
  "section"
  "direction"
  "subgraph"
] @keyword
  (#mermaid-clean-row? @keyword))

((comment) @comment @spell
  (#mermaid-clean-row? @comment))

([
  ":"
  (sequence_signal_plus_sign)
  (sequence_signal_minus_sign)
  (class_visibility_public)
  (class_visibility_private)
  (class_visibility_protected)
  (class_visibility_internal)
  (state_division)
] @punctuation.delimiter
  (#mermaid-clean-row? @punctuation.delimiter))

([
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket
  (#mermaid-clean-row? @punctuation.bracket))

([
  "-->"
  (solid_arrow)
  (dotted_arrow)
  (solid_open_arrow)
  (dotted_open_arrow)
  (solid_cross)
  (dotted_cross)
  (solid_point)
  (dotted_point)
] @operator
  (#mermaid-clean-row? @operator))

([
  (class_reltype_aggregation)
  (class_reltype_extension)
  (class_reltype_composition)
  (class_reltype_dependency)
  (class_linetype_solid)
  (class_linetype_dotted)
  "&"
] @operator
  (#mermaid-clean-row? @operator))

((sequence_actor) @variable.member
  (#mermaid-clean-row? @variable.member))

((class_name) @variable.member
  (#mermaid-clean-row? @variable.member))

((state_name) @variable.member
  (#mermaid-clean-row? @variable.member))

((gantt_task_text) @variable.member
  (#mermaid-clean-row? @variable.member))

([
  (class_annotation_line)
  (class_stmt_annotation)
  (class_generics)
  (state_annotation_fork)
  (state_annotation_join)
  (state_annotation_choice)
] @attribute
  (#mermaid-clean-row? @attribute))

((directive) @keyword.import
  (#mermaid-clean-row? @keyword.import))

((pie_label) @string
  (#mermaid-clean-row? @string))

((pie_value) @number.float
  (#mermaid-clean-row? @number.float))

([
  (flowchart_direction_lr)
  (flowchart_direction_rl)
  (flowchart_direction_tb)
  (flowchart_direction_bt)
] @constant
  (#mermaid-clean-row? @constant))

((flow_vertex_id) @variable.member
  (#mermaid-clean-row? @variable.member))

([
  (flow_link_arrow)
  (flow_link_arrow_start)
] @operator
  (#mermaid-clean-row? @operator))

((flow_link_arrowtext
  "|" @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_square
  [
    "["
    "]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_circle
  [
    "(("
    "))"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_ellipse
  [
    "(-"
    "-)"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_stadium
  [
    "(["
    "])"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_subroutine
  [
    "[["
    "]]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_rect
  [
    "[|"
    "|]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_cylinder
  [
    "[("
    ")]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_round
  [
    "("
    ")"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_diamond
  [
    "{"
    "}"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_hexagon
  [
    "{{"
    "}}"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_odd
  [
    ">"
    "]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_trapezoid
  [
    "[/"
    "\\]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_inv_trapezoid
  [
    "[\\"
    "/]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_leanright
  [
    "[/"
    "/]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_vertex_leanleft
  [
    "[\\"
    "\\]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

((flow_stmt_subgraph
  [
    "["
    "]"
  ] @punctuation.bracket)
  (#mermaid-clean-row? @punctuation.bracket))

([
  (er_cardinarity_zero_or_one)
  (er_cardinarity_zero_or_more)
  (er_cardinarity_one_or_more)
  (er_cardinarity_only_one)
  (er_reltype_non_identifying)
  (er_reltype_identifying)
] @operator
  (#mermaid-clean-row? @operator))

((er_entity_name) @variable.member
  (#mermaid-clean-row? @variable.member))

((er_attribute_type) @type
  (#mermaid-clean-row? @type))

((er_attribute_name) @variable.member
  (#mermaid-clean-row? @variable.member))

([
  (er_attribute_key_type_pk)
  (er_attribute_key_type_fk)
] @keyword.modifier
  (#mermaid-clean-row? @keyword.modifier))

((er_attribute_comment) @string @spell
  (#mermaid-clean-row? @string))

