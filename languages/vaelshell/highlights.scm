; VaelShell highlight queries shared by Zed, Neovim (nvim-treesitter), and Helix.

; Comments and shebang
(shebang) @comment
(line_comment) @comment
(block_comment) @comment

; Strings and heredocs
(single_quoted_string) @string
(double_quoted_string) @string
(backtick_string) @string
(heredoc) @string
(heredoc_start) @operator
(heredoc_end) @operator
(escape_sequence) @constant.character.escape
(line_continuation) @constant.character.escape

; Literals
(number) @number
(duration) @number
(true) @boolean
(false) @boolean
(null) @constant.builtin
(undefined) @constant.builtin

; Types
(type_identifier) @type
(typedef_declaration name: (type_identifier) @type.definition)

; Variables and parameters
(variable) @variable
(env_variable_name) @variable
(env_default) @string
(parameter name: (identifier) @variable.parameter)
(closure_expression parameter: (identifier) @variable.parameter)
(closure_expression parameter: (variable) @variable.parameter)
(catch_clause parameter: (identifier) @variable.parameter)
(destructuring_pattern name: (identifier) @variable)
(variable_interpolation name: (identifier) @variable)
(variable_interpolation member: (identifier) @property)

; Functions and commands
(function_declaration name: (identifier) @function)
(call_expression function: (identifier) @function.call)
(call_expression function: (variable) @function.call)
(command_invocation name: (identifier) @function.call)
(builtin_reference name: (identifier) @function.builtin)
(builtin_reference "builtin:" @keyword)

; Modules
(module_path) @module
(version_spec) @constant

; Flags and paths
(long_flag) @variable.parameter
(short_flag) @variable.parameter
(path_token) @string

; Attributes
(attribute name: (attribute_name) @attribute)

; Record fields, named arguments, and members
(record_pair key: (identifier) @property)
(named_argument name: (identifier) @property)
(member_expression member: (identifier) @property)
(call_expression function: (member_expression member: (identifier) @function.call))
(command_invocation name: (member_expression member: (identifier) @function.call))

; Keywords
[
  "if"
  "else"
  "switch"
  "case"
  "default"
  "fallthrough"
  "match"
  "for"
  "in"
  "while"
  "try"
  "catch"
  "defer"
  "return"
  "break"
  "continue"
] @keyword.control

[
  "var"
  "let"
  "const"
  "typedef"
] @keyword

"fn" @keyword.function

[
  "import"
  "export"
  "from"
  "module"
] @keyword

; Operators
(binary_expression operator: _ @keyword.operator)
(logical_expression operator: _ @keyword.operator)
(unary_expression operator: _ @keyword.operator)
(range_expression operator: _ @keyword.operator)
(assignment_expression operator: _ @operator)
(pipeline_expression "|" @operator)
(ternary_expression "?" @operator)
(ternary_expression ":" @operator)
(match_arm "=>" @operator)
(env_expansion operator: _ @operator)
(spread_element "..." @operator)
(parameter "..." @operator)

[
  "+"
  "-"
  "*"
  "/"
  "%"
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  "&&"
  "||"
  "!"
  "="
  "+="
  "-="
  ":="
  ".."
  "..="
] @operator

; Punctuation
[
  "{"
  "}"
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  ","
  ";"
  ":"
  "."
] @punctuation.delimiter

"@" @punctuation.special
"$" @punctuation.special
"${" @punctuation.special
"$[" @punctuation.special
"$(" @punctuation.special
"'" @punctuation.special
"\"" @punctuation.special
"`" @punctuation.special
