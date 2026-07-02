SRC_DIR = src
BIN_DIR = bin
SOURCES_FILE = sources.txt

all: compile

compile: clean
	@echo "Compiling Java source files..."
	@mkdir -p $(BIN_DIR)
	@find $(SRC_DIR) -name "*.java" > $(SOURCES_FILE)
	@javac -d $(BIN_DIR) @$(SOURCES_FILE)
	@rm -f $(SOURCES_FILE)
	@echo "Compilation successful."

clean:
	@echo "Cleaning up old binaries."
	@rm -rf $(BIN_DIR)

run:
	@echo -n "Provide scenario file: "; \
	read file; \
	java -cp $(BIN_DIR) main.Main "$$file"

.PHONY: all compile clean run
