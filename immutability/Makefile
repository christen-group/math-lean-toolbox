# Build: make        Run: ./immutability
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean immutability/immutability.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

immutability: immutability.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f immutability

.PHONY: clean
