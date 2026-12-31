# Each exercise has its own Makefile in exNN/. This one builds and tests them all.

EXERCISES	:= $(sort $(wildcard ex*))

all:		## build every exercise
			@for e in $(EXERCISES); do $(MAKE) -s -C $$e || exit 1; done

test:		## recorded runs under AddressSanitizer, LeakSanitizer and UBSan
			python3 tests/golden_run.py

clean:		## remove objects
			@for e in $(EXERCISES); do $(MAKE) -s -C $$e clean; done

fclean:		## remove objects and programs
			@for e in $(EXERCISES); do $(MAKE) -s -C $$e fclean; done

re:			fclean all

help:		## list targets
			@grep -E '^[a-z0-9-]+:.*##' Makefile | sed 's/:.*##/\t/' | expand -t 14

.PHONY:		all test clean fclean re help
