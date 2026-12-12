.PHONY: check-all

# make check in each repository that has a Makefile, in dependency order; stops at the first failure.
check-all:
	@for dir in Core Drivers Steps Tools; do \
	  if [ -f $$dir/Makefile ]; then \
	    echo "== make check in $$dir"; $(MAKE) -C $$dir check || exit 1; \
	  else \
	    echo "== $$dir: no Makefile yet, skipped"; \
	  fi; \
	done
