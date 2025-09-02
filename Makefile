NAME    = libasm.a
CC      = gcc
ASM     = nasm
AR      = ar
CFLAGS  = -Wall -Wextra -Werror
ASFLAGS = -f elf64

SRC = \
  src/ft_strlen.s \
  src/ft_strcpy.s

OBJ = $(SRC:.s=.o)

EXEC = test_libasm

all: $(NAME) $(EXEC)

$(NAME): $(OBJ)
	$(AR) rcs $@ $^

$(EXEC): main.c $(NAME)
	$(CC) $(CFLAGS) main.c -L. -lasm -o $(EXEC)

%.o: %.s
	$(ASM) $(ASFLAGS) $< -o $@

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME) $(EXEC)

re: fclean all
