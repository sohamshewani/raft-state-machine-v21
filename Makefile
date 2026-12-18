all: src/main/build

src/main/build: src/main/raft_state_machine.o
	g++ -o $@ $^ -std=c++17 -lstdc++

src/main/raft_state_machine.o: src/main/raft_state_machine.cpp
	g++ -c -o $@ $< -std=c++17 -lstdc++

include/raft.h:
	@echo 'Include file already exists'

test: tests/test_runner
	./tests/test_runner

.PHONY: clean

clean:
	rm -f src/main/build src/main/raft_state_machine.o