# Makefile para Práctica 2
FLAGS = -g -Wall

# Crear carpeta bin si no existe
$(shell mkdir -p bin)

# --- EJECUTABLES ---

bin/testTableEntry: testTableEntry.cpp TableEntry.h
	g++ -o bin/testTableEntry testTableEntry.cpp $(FLAGS)

bin/testHashTable: testHashTable.cpp HashTable.h Dict.h TableEntry.h ListLinked.h
	g++ -o bin/testHashTable testHashTable.cpp $(FLAGS)

bin/testBSTree: testBSTree.cpp BSTree.h BSNode.h
	g++ -o bin/testBSTree testBSTree.cpp $(FLAGS)

bin/testBSTreeDict: testBSTreeDict.cpp BSTreeDict.h BSNode.h BSTree.h Dict.h TableEntry.h
	g++ -o bin/testBSTreeDict testBSTreeDict.cpp $(FLAGS)

# --- COMANDOS ---

all: bin/testTableEntry bin/testHashTable bin/testBSTree bin/testBSTreeDict

clean:
	rm -rf *.o bin/*
