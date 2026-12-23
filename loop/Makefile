# Build: make        Run: ./loop
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean loop/loop.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

loop: loop.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f loop

.PHONY: clean
