# Build: make        Run: ./option
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean option/option.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

option: option.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f option

.PHONY: clean
