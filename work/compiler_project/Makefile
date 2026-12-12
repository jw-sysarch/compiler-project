CC = gcc
CFLAGS = -Wall -Wextra
FLEX = flex

.PHONY: all clean
all: cminus_cimpl cminus_lex

cminus_cimpl: main.o util.o scan.o
	$(CC) $(LDFLAGS) -o $@ $^ $(LDLIBS)

cminus_lex: main.o util.o lex.yy.o
	$(CC) $(LDFLAGS) -o $@ $^ $(LDLIBS)

main.o scan.o lex.yy.o: globals.h util.h scan.h
util.o: globals.h util.h

lex.yy.c: lex/cminus.l
	$(FLEX) -o $@ $<

clean:
	$(RM) cminus_cimpl cminus_lex main.o util.o scan.o lex.yy.o lex.yy.c
