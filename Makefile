.PHONY : help

help:
	@echo "help:";
	@echo "  make kawa";
	@echo "  make clean";

.PHONY : kawa

kawa : fib-kawa

fib-kawa : fib-kawa.jar
	$(file >fib-kawa, #!/bin/bash)
	$(file >>fib-kawa, )
	$(file >>fib-kawa, java -jar fib-kawa.jar $$@)
	chmod a+x fib-kawa

fib-kawa.jar : Fib-kawa.class MANIFEST.MF
	jar -c -m MANIFEST.MF -f fib-kawa.jar Fib-kawa.class

Fib-kawa.class : Fib-kawa.scm
	kawa --main -T Fib-kawa -C Fib-kawa.scm

.PHONY : clean

clean :
	rm -f fib-kawa fib-kawa.jar Fib-kawa.class
