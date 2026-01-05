TM=/usr/bin/time -p

.PHONY : profile all

profile : all
	# ---------------------------------------------------------------------------- 
	$(TM) ./fib-kawa 7777
	# ---------------------------------------------------------------------------- 
	$(TM) ./fib-jigloo 7777
	# ---------------------------------------------------------------------------- 
	$(TM) ./fib-cigloo 7777
	
all : kawa jigloo cigloo

.PHONY : help

help:
	@echo "help:";
	@echo "  make kawa";
	@echo "  make jigloo";
	@echo "  make cigloo";
	@echo "  make all";
	@echo "  make clean";

.PHONY : kawa

kawa : fib-kawa

fib-kawa : fib-kawa.jar
	$(file >fib-kawa, #!/bin/sh)
	$(file >>fib-kawa, )
	$(file >>fib-kawa, java -jar fib-kawa.jar $$*)
	chmod a+x fib-kawa

fib-kawa.jar : Fib-kawa.class MANIFEST.MF
	jar -c -m MANIFEST.MF -f fib-kawa.jar Fib-kawa.class

Fib-kawa.class : Fib-kawa.scm
	kawa --main -T Fib-kawa -C Fib-kawa.scm

.PHONY : jigloo

jigloo: fib-jigloo
	
fib-jigloo : fib-bigloo.scm
	bigloo -jvm -o fib-jigloo fib-bigloo.scm

.PHONY : cigloo

cigloo : fib-cigloo

fib-cigloo : fib-bigloo.scm
	bigloo -o fib-cigloo fib-bigloo.scm

.PHONY : clean

clean :
	rm -f fib-kawa fib-kawa.jar Fib-kawa.class
	rm -f fib-jigloo BgL_fibzd2bigloozd2.class
	rm -f fib-cigloo fib-bigloo.o

