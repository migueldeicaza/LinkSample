build:
	swift build -c release

dead-plain:
	nm -m .build/release/SimpleLibrary.build/SimpleLibrary.swift.o | swift demangle | grep 'no dead strip'

dead-strip:
	nm -m .build/release/SimpleLibraryStrip.build/SimpleLibrary.swift.o | swift demangle | grep 'no dead strip'

strings:
	strings .build/release/ConsumerStrip
