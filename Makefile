CXX      := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -g
LDLIBS   := -lsfml-graphics -lsfml-window -lsfml-system
TARGET   := particles

SRCS := main.cpp Engine.cpp Particle.cpp Matrices.cpp
OBJS := $(SRCS:.cpp=.o)

.PHONY: all run clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(OBJS) -o $@ $(LDLIBS)

%.o: %.cpp Engine.h Particle.h Matrices.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)
