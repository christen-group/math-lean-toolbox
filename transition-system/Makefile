# Build: make        Run: ./transition-system
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean transition-system/transition-system.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

transition-system: transition-system.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f transition-system

.PHONY: clean
