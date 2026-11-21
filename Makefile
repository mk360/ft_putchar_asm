
main:
	nasm -f elf64 ft_putchar.asm -o ft_putchar.o
	gcc ft_putchar.o main.c -o test