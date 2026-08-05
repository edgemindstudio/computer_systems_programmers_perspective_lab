CC := clang

CPPFLAGS :=
CFLAGS := \
	-std=c17 \
	-Wall \
	-Wextra \
	-Wpedantic \
	-Wconversion \
	-Wshadow \
	-Wformat=2 \
	-Wundef \
	-g3 \
	-O0

LDFLAGS :=
LDLIBS :=

BUILD_DIR := build
SOURCE := src/smoke_test.c
PREPROCESSED := $(BUILD_DIR)/smoke_test.i
ASSEMBLY := $(BUILD_DIR)/smoke_test.s
OBJECT := $(BUILD_DIR)/smoke_test.o
TARGET := $(BUILD_DIR)/smoke_test

.PHONY: all run preprocess assembly object inspect clean help

all: $(TARGET)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(PREPROCESSED): $(SOURCE) | $(BUILD_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) -E $(SOURCE) -o $(PREPROCESSED)

$(ASSEMBLY): $(SOURCE) | $(BUILD_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) -S $(SOURCE) -o $(ASSEMBLY)

$(OBJECT): $(SOURCE) | $(BUILD_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $(SOURCE) -o $(OBJECT)

$(TARGET): $(OBJECT)
	$(CC) $(OBJECT) $(LDFLAGS) $(LDLIBS) -o $(TARGET)

preprocess: $(PREPROCESSED)

assembly: $(ASSEMBLY)

object: $(OBJECT)

run: $(TARGET)
	./$(TARGET)

inspect: $(TARGET)
	file $(TARGET)
	size $(TARGET)
	readelf -h $(TARGET)
	nm -n $(OBJECT)

clean:
	rm -rf $(BUILD_DIR)

help:
	@printf '%s\n' \
		'make             Build the executable' \
		'make run         Build and run the executable' \
		'make preprocess  Generate preprocessed C output' \
		'make assembly    Generate assembly output' \
		'make object      Generate the object file' \
		'make inspect     Inspect the executable and object file' \
		'make clean       Remove generated artifacts' \
		'make help        Display available targets'
