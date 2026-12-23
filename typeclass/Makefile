# Build: make        Run: ./typeclass
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean typeclass/typeclass.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

typeclass: typeclass.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f typeclass

.PHONY: clean
