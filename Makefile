TARGET = calculator
BUILD_DIR = build
CXX = g++
CXXFLAGS = -std=c++17

all: $(BUILD_DIR) $(BUILD_DIR)/$(TARGET)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BUILD_DIR)/$(TARGET): $(BUILD_DIR)/lex.yy.c $(BUILD_DIR)/parser.tab.c
	$(CXX) $(CXXFLAGS) $^ -o $@
	@echo "Build success"

$(BUILD_DIR)/parser.tab.c $(BUILD_DIR)/parser.tab.h: parser.y | $(BUILD_DIR)
	bison -d parser.y -o $(BUILD_DIR)/parser.tab.c

$(BUILD_DIR)/lex.yy.c: lexer.l $(BUILD_DIR)/parser.tab.h | $(BUILD_DIR)
	flex -o $(BUILD_DIR)/lex.yy.c lexer.l

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean