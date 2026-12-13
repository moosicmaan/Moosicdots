; extends

(command
  name: (command_name
    (word) @_cmd)
  argument: (raw_string) @injection.content
  (#eq? @_cmd "jq")
  (#set! injection.language "jq"))

(command
  name: (command_name
    (word) @_cmd)
  argument: (raw_string) @injection.content
  (#eq? @_cmd "awk")
  (#set! injection.language "awk"))

(command
  name: (command_name
    (word) @_cmd)
  argument: (raw_string) @injection.content
  (#eq? @_cmd "python3")
  (#set! injection.language "python3"))

(command
  name: (command_name
    (word) @_cmd)
  argument: (raw_string) @injection.content
  (#eq? @_cmd "python")
  (#set! injection.language "python"))

