# Build: make        Run: ./sum-type
# Needs C++23. On Ubuntu 24.04: make CXX=clang++ STDLIB=-stdlib=libc++
# Lean side: from the top folder, lake env lean sum-type/sum-type.lean
STDLIB   ?=
CXXFLAGS ?= -std=c++23 -O2 -Wall -Wextra -Wpedantic $(STDLIB)

sum-type: sum-type.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

clean:
	rm -f sum-type

.PHONY: clean
