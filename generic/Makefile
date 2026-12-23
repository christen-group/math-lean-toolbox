# Build: make        Run: ./generic
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean generic/generic.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

generic: generic.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f generic

.PHONY: clean
