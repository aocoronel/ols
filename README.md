# ols

This is a soft fork from https://github.com/DanielGavin/ols. This fork strips all the functionality from ols that I don't need, so I don't have to customize a ols.json all the time, neither let the lsp waste resources.

## Installation

```bash
cd ols

# for windows
./build.bat
# To install the odinfmt formatter
./odinfmt.bat

# for linux and macos
./build.sh
# To install the odinfmt formatter
./odinfmt.sh
```

In order for `ols` to find symbols for builtin types and procedures, the `builtin` folder in the repo needs to be located next to the `ols` binary. Alternatively you can specify the path to this folder using the `OLS_BUILTIN_FOLDER` environment variable.

### Configuration

In order for the language server to index your files, it must know about your collections.

To do that you can configure ols via an `ols.json` (or `ols.jsonc`) file (it should be located at the root of your workspace).

Or you can provide the configuration via your editor of choice.


Example of `ols.json`:


```json
{
	"$schema": "https://raw.githubusercontent.com/DanielGavin/ols/master/misc/ols.schema.json",
	"collections": [
		{ "name": "custom_collection", "path": "c:/path/to/collection" }
	],
	"profile": "default",
	"profiles": [
		{ "name": "default", "checker_path": ["src"], "defines": { "ODIN_DEBUG": "false" }},
		{ "name": "linux_profile", "os": "linux", "checker_path": ["src/main.odin"], "defines": { "ODIN_DEBUG": "false" }},
		{ "name": "mac_profile", "os": "darwin", "arch": "arm64", "defines": { "ODIN_DEBUG": "false" }},
		{ "name": "windows_profile", "os": "windows", "checker_path": ["src"], "defines": { "ODIN_DEBUG": "false" }}
	]
}
```

Options:

<<<<<<< HEAD
- `enable_format`: removed.
- `enable_hover`: Enables hover feature. _(Always enabled)_
- `enable_hover_layout`: Show the memory layout (size, alignment, field offsets and padding) of types on hover. Computed by ols from the resolved types, for the configured `profile` arch. This feature is experimental and the reported layout may not always match the compiler. _(Always enabled)_
- `enable_document_symbols`: Turns on outline of all your global declarations in your document. _(Always enabled)_
- `enable_fake_methods`: Turn on fake methods completion. This is currently highly experimental and requires client snippet support. _(Always enabled)_
- `enable_overload_resolution`: Enable go-to-definition to resolve overloaded procedures from procedure groups based on call arguments. _(Always enabled)_
- `enable_references`: Turns on finding references for a symbol. _(Always enabled)_
- `enable_document_highlights`: removed.
- `enable_document_links`: removed.
- `enable_completions`: Enables completion results. _(Always enabled)_
- `enable_completion_matching`: Attempt to match types and pointers when passing arguments to procedures. _(Always enabled)_
- `enable_unused_imports_reporting`: removed.
- `enable_unused_imports_on_change`: removed.
- `enable_inlay_hints_params`: removed.
- `enable_inlay_hints_default_params`: removed.
- `enable_inlay_hints_implicit_return`: removed.
- `enable_inlay_hints_optional_result`: removed.
- `enable_inlay_hints_variable_types`: removed.
- `enable_inlay_hints_using`: removed.
- `enable_semantic_tokens`: removed.
- `enable_snippets`: removed.
- `enable_procedure_snippet`: removed.
- `enable_checker_only_saved`: removed.
- `enable_compiler_semantics`: removed.
	- `enable_checker_on_change`: removed.
	- `checker_on_change_delay`: removed.
    - `enable_fade_untaken_when_branches`: removed.
- `enable_checker_workspace_diagnostics`: removed.
- `enable_auto_import`: Automatically import packages that aren't in your import on completion. _(Always enabled)_
- `enable_auto_import_skip_hidden_paths`: Skip hidden directories when discovering packages for auto-import. _(Always enabled)_
- `enable_add_import_to_bottom`: Imports are append to end of the file. *(Configurable)*
- `enable_comp_lit_signature_help`: Provide signature help for comp lits such as when instantiating structs. Will not display correctly on some editors such as vscode. _(Always enabled)_
- `enable_comp_lit_signature_help_use_docs`: Put signature help for comp lits in the documentation. This will allow it to be rendered nicely using markdown in editors that render the label without colour on one line. _(Always enabled)_
- `enable_code_action_invert_if`: removed.
- `struct_fields_underscore_visibility`: removed.
- `enable_parser_errors`: removed.
- `enable_diagnostics`: removed.
- `odin_command`: Specify the location to your Odin executable, rather than relying on the environment path. _(Configurable)_
- `odin_root_override`: Allows you to specify a custom `ODIN_ROOT` that `ols` will use to look for `odin` core libraries when implementing custom runtimes. _(Configurable)_
- `checker_args`: removed.
- `checker_skip_packages`: removed.
- `completion_exclude_attributes`: Filter procedures that include the provided attributes from completions. For example `@(test)`. _(Configurable)_
- `verbose`: Logs warnings instead of just errors. _(Configurable)_
- `profile`: What profile to currently use. _(Configurable)_
- `profiles`: List of different profiles that describe the environment ols is running under. This allows you to define different operating systems, architectures and defines for `ols` to use during development, easily switching between them using the `profile` configuration. _(Configurable)_

	- `profiles[].exclude_path`: Excludes workspace-symbol from search if package matches the list. Paths are relative to the workspace root.\
	  `foo/bar` excludes only that directory;\
	  `foo/bar/**` excludes base directory and it's descendants;\
	  `foo/bar/*` excludes only descendants, including nested ones, but not the base directory.

### Odinfmt configurations

> Note: odinfmt is currently untouched.

Odinfmt reads configuration through `odinfmt.json`.

Example:

```json
{
	"$schema": "https://raw.githubusercontent.com/DanielGavin/ols/master/misc/odinfmt.schema.json",
	"character_width": 80,
	"tabs": true,
	"tabs_width": 4
}
```

Options:

- `character_width`: How many characters it takes before it line breaks it.

- `spaces`: How many spaces is in one indentation.

- `newline_limit`: The limit of newlines between statements and declarations.

- `tabs`: Tabs or spaces.

- `tabs_width`: How many characters one tab represents.

- `convert_do`: Convert all do statements to brace blocks.

- `brace_style`: Style of braces. One of `_1TBS`, `Allman`, `Stroustrup`, `K_And_R`.

- `indent_cases`: Indent case statements within a switch.

- `newline_style`: Line endings to use. One of `CRLF`, `LF`.

- `sort_imports`: A boolean that defaults to true, which can be set to false to disable sorting imports.

- `inline_single_stmt_case`: When statement in the clause contains one simple statement, it will inline the case and statement in one line.

- `spaces_around_colons`: Put a space on both sides of a single colon during variable/field declaration, such as `foo : bar`

- `space_single_line_blocks`: Put spaces around braces of single-line blocks: `{return 0}` => `{ return 0 }`

- `align_struct_fields`: Align the types of struct fields so they all start at the same column.

- `align_struct_values`: Align the values of struct fields when assigning a struct value to a variable so they all start at the same column.

- `align_comments`: Align trailing line comments on consecutive lines so they all start at the same column. The alignment resets on a blank line, a line without a trailing comment, or a change in indentation. Standalone comment lines and `/* */` block comments are not aligned.

- `multiline_composite_literals`: When enabled, composite literals that were written across multiple lines are kept multiline.

- `preserve_struct_blank_lines`: Preserve blank lines between struct fields, up to `newline_limit`.

## Features

Support Language server features:

-   Completion
-   Go to definition
-   Semantic tokens
-   Document symbols
-   Rename
-   References
-   Signature help
-   Hover
