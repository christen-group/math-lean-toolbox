# Build: make        Run: ./array
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean array/array.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

array: array.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f array

.PHONY: clean
