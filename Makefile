.PHONY: all test clean
CC = gcc
CFLAGS = -Wall -Wextra  
all : cmdcalc 
main.o: main.c
	$(CC) -c main.c $(CFLAGS)
decode.o : decode.c
	$(CC) -c decode.c $(CFLAGS)
calculate.o : calculate.c
	$(CC) -c calculate.c $(CFLAGS)
cmdcalc : main.o calculate.o decode.o
	$(CC) main.o calculate.o decode.o -o cmdcalc
clean : 
	rm *.o cmdcalc
test : cmdcalc
	./cmdcalc 41 + 33 111 - 8 22 \* 5 221 % 111 100 + 13 -k 2 


