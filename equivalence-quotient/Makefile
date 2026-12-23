# Build: make        Run: ./equivalence-quotient
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean equivalence-quotient/equivalence-quotient.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

equivalence-quotient: equivalence-quotient.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f equivalence-quotient

.PHONY: clean
