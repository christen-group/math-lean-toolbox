# Build: make        Run: ./termination
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean termination/termination.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

termination: termination.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f termination

.PHONY: clean
