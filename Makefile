all:
	gcc-13 --version
	nasm --version
	gcc-13 -g -c -O3 main.c -o main.o -fno-stack-protector
	nasm -felf64 rv.asm -o rv.o
	nasm -felf64 r.asm -o r.o
	gcc-13 -flto main.o rv.o r.o -o main -no-pie -fno-stack-protector
	rm *.o
