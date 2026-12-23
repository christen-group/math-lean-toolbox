# Build: make        Run: ./enum
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean enum/enum.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

enum: enum.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f enum

.PHONY: clean
