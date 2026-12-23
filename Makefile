BLOOD ?= $(HOME)/.blood/bin/blood
BUILD_DIR ?= build
EXAMPLE ?= $(BUILD_DIR)/speculative-example

.PHONY: all check lint test test-release seed-test release build clean

all: check lint test test-release release

check:
	$(BLOOD) check

lint:
	$(BLOOD) lint

test:
	$(BLOOD) test
	$(BLOOD) test --release --seed 1729

test-release:
	$(BLOOD) test --release

seed-test:
	$(BLOOD) test --release --seed 1729

release:
	mkdir -p $(BUILD_DIR)
	$(BLOOD) build speculative.example.main --release -o $(EXAMPLE)

build: release

clean:
	rm -rf $(BUILD_DIR)
