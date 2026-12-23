# C++ side:   make            builds every entry's program
#             make CXX=clang++ STDLIB=-stdlib=libc++   on Ubuntu 24.04
# Lean side:  make lean       checks every entry's .lean file against Mathlib and CSLib
#             (first time: lake exe cache get, see README.md)
# Index:      make check      checks that README.md lists every entry
ENTRIES := $(patsubst %/Makefile,%,$(filter-out scripts/Makefile,$(wildcard */Makefile)))

all:
	@for e in $(ENTRIES); do echo "== $$e"; $(MAKE) -s -C $$e || exit 1; done

lean:
	@scripts/check_lean.sh

clean:
	@for e in $(ENTRIES); do $(MAKE) -s -C $$e clean; done

check:
	@scripts/check_index.sh

.PHONY: all lean clean check
