# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -std=c99

# Name of the final executable
TARGET = program

# Object files
OBJS = main.o mathutils.o

# Rule to build the executable
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $(OBJS) -o $(TARGET)

# Rules to build object files from source files
main.o: main.c mathutils.h
mathutils.o: mathutils.c mathutils.h

# Clean up compiled files
clean:
	rm -f $(OBJS) $(TARGET)
