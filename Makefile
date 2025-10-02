# A simple Makefile for compiling small SDL projects

# set the compiler
CC := g++

# set the compiler flags. Make sure you have SDL2 and SDL2_image development libraries installed.
# For example, on Debian/Ubuntu: sudo apt-get install libsdl2-dev libsdl2-image-dev
CFLAGS := `sdl2-config --libs --cflags` -ggdb3 -O0 --std=c++11 -Wall -lSDL2_image -lm

# add header files here
HDRS := Chip8.h

# add source files here
SRCS :=  test.cpp Chip8.cpp main.cpp

# generate names of object files
OBJS := $(SRCS:.cpp=.o)

# name of executable
EXEC := test

# default recipe
all: $(EXEC)

# recipe for building the final executable
$(EXEC): $(OBJS) $(HDRS) Makefile
	$(CC) -o $@ $(OBJS) $(CFLAGS)

# recipe for building object files
$(OBJS): $(@:.o=.cpp) $(HDRS) Makefile
	$(CC) -o $@ -c $(@:.o=.cpp) $(CFLAGS)

# recipe to clean the workspace
clean:
	rm -f $(EXEC) $(OBJS)

.PHONY: all clean