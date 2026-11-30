# Build the optional Neovim Tree-sitter parser for Zov.
#
# The parser is deliberately a local build target: runtime parsers are
# installed by users or plugin managers, and release archives ship sources.
# Use -j? for parallel builds; tree-sitter handles its own compilation.

TREE_SITTER ?= tree-sitter
TARGET = parser/zov.so

# In the repository build the shared grammar at the repository root. In the
# released zov.nvim plugin archive, grammar.js is bundled at the plugin root.
ifeq ($(wildcard ./grammar.js),)
PARSER_DIR = ..
else
PARSER_DIR = .
endif
GRAMMAR = $(PARSER_DIR)/grammar.js

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(GRAMMAR)
	@mkdir -p $(@D)
	cd $(PARSER_DIR) && $(TREE_SITTER) generate && $(TREE_SITTER) build -o $(CURDIR)/$@

clean:
	rm -rf parser