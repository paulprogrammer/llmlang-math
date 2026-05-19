# llmlang-math Makefile

# Tools
LLMLANG = llmlang
LLM_CLANG = llm-clang

# Directories
SRC_DIR = src
INC_DIR = include
LIB_DIR = lib
TEST_DIR = tests

# Files
SRCS = $(wildcard $(SRC_DIR)/*.llm)
OBJS = $(patsubst $(SRC_DIR)/%.llm, $(LIB_DIR)/%.o, $(SRCS))
SIGS = $(patsubst $(SRC_DIR)/%.llm, $(INC_DIR)/%.llms, $(SRCS))

.PHONY: all clean test signatures

# Default target
all: signatures $(OBJS)

# Generate signatures and object files
$(LIB_DIR)/%.o: $(SRC_DIR)/%.llm
	@mkdir -p $(LIB_DIR)
	@mkdir -p $(INC_DIR)
	$(LLMLANG) $< -o $@ --emit-sig
	@# The compiler currently outputs [output_name].llms
	@if [ -f $@.llms ]; then mv $@.llms $(INC_DIR)/$*.llms; fi

# Explicitly ensure signatures are in the include directory
signatures: $(SIGS)

$(INC_DIR)/%.llms: $(LIB_DIR)/%.o
	@# Handled by the %.o rule above

clean:
	rm -rf $(LIB_DIR) $(INC_DIR)
	rm -f $(TEST_DIR)/*_bin

test: all
	@echo "Testing library linking..."
	@if [ -f $(TEST_DIR)/test_math.llm ]; then \
		$(LLM_CLANG) $(TEST_DIR)/test_math.llm $(LIB_DIR)/math.o -o $(TEST_DIR)/test_math_bin -lm && \
		$(TEST_DIR)/test_math_bin; \
	else \
		echo "No test file found in $(TEST_DIR)/. Create test_math.llm to run tests."; \
	fi
