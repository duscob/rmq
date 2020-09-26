CC=g++
CFLAGS=-std=c++11 -O3 -DNDEBUG -march=native

all: index

Basic_rmq.o: src/Basic_rmq.cpp
	$(CC) $(CFLAGS) -c src/Basic_rmq.cpp -I include/

RMQRMM64.o: src/RMQRMM64.cpp
	$(CC) $(CFLAGS) -c src/RMQRMM64.cpp -I include/

index: Basic_rmq.o RMQRMM64.o
	ar rc librmqrmmBP.a Basic_rmq.o RMQRMM64.o

test:
	@$(CC) $(CFLAGS) test/rmqrmmBP.cpp -o rmqrmmBP librmqrmmBP.a -I include/

clean:
	-rm *~ *.o *.bak 
cleanall:
	-rm *~ *.o *.bak .a
