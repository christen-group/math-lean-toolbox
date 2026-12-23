# Build: make        Run: ./proof-of-property
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean proof-of-property/proof-of-property.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

proof-of-property: proof-of-property.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f proof-of-property

.PHONY: clean
