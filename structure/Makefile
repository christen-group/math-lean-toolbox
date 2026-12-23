# Build: make        Run: ./structure
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean structure/structure.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

structure: structure.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f structure

.PHONY: clean
