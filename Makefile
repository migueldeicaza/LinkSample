build:
	rm -rf .build; swift build -c release | tee raw.log | swift demangle

dead-plain:
	nm -m .build/release/SimpleLibrary.build/SimpleLibrary.swift.o | swift demangle | grep 'no dead strip'

dead-strip:
	nm -m .build/release/SimpleLibraryStrip.build/SimpleLibrary.swift.o | swift demangle | grep 'no dead strip'

strings: build
	strings .build/release/ConsumerStrip

spot: build
	strings .build/release/ConsumerStrip | grep METHOD_UNUSED_BUT_OVERRIDABLE; if test $$? = 0; then echo fail: the method is still there; exit 1; else echo "SUCCESS.   The method is gone"; fi
