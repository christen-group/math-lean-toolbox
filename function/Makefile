# Build: make        Run: ./function
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean function/function.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

function: function.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f function

.PHONY: clean
