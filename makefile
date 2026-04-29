CXX = g++
CFLAGS = -Wall -g -O2

TARGET = programa_app
SRC = main.cpp mates.cpp
OBJ = main.o mates.o

all: $(TARGET) 

$(TARGET): $(OBJ)
	$(CXX) $(OBJ) -o $(TARGET) 

main.o: main.cpp mates.h
	$(CXX) $(CFLAGS) -c main.cpp
mates.o: mates.cpp mates.h
	$(CXX) $(CFLAGS) -c mates.cpp

clean:
	rm -f *.o $(TARGET)

rebuild: clean all