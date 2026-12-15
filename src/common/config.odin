package common

ConfigProfile :: struct {
	os:           string,
	arch:         string,
	name:         string,
	checker_path: [dynamic]string,
	defines:      map[string]string,
	exclude_path: [dynamic]string,
}

StructFieldUnderscoreMeaning :: enum {
	None,
	Private_File,
	Private_Package,
}

Config :: struct {
	workspace_folders:                       [dynamic]WorkspaceFolder,
	completion_support_md:                   bool,
	completion_insert_replace_support:       bool,
	hover_support_md:                        bool,
	signature_offset_support:                bool,
	collections:                             map[string]string,
	running:                                 bool,
	verbose:                                 bool,
	enable_add_import_to_bottom:             bool,
	enable_auto_import:                      bool,
	enable_auto_import_skip_hidden_paths:    bool,
	enable_comp_lit_signature_help:          bool,
	enable_comp_lit_signature_help_use_docs: bool,
	enable_completion_matching:              bool,
	enable_completions:                      bool,
	enable_document_symbols:                 bool,
	enable_fake_method:                      bool,
	enable_hover:                            bool,
	enable_hover_layout:                     bool,
	enable_label_details:                    bool,
	enable_overload_resolution:              bool,
	enable_procedure_context:                bool,
	enable_references:                       bool,
	enable_std_references:                   bool,
	thread_count:                            int,
	file_log:                                bool,
	odin_command:                            string,
	odin_root_override:                      string,
	completion_exclude_attributes:           map[string]struct{},
	client_name:                             string,
	profile:                                 ConfigProfile,
	builtin_path:                            string,
}

config: Config
