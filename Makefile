# -----------------------------------------------
# Makefile para el Sistema de Tienda
# -----------------------------------------------

# Compilador que usaremos
CC = gcc


CFLAGS = -Wall -g

OBJS = main.o usuarios.o productos.o


TARGET = sistema_tienda.exe

# -----------------------------------------------
# REGLAS
# -----------------------------------------------


all: $(TARGET)


$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)


main.o: main.c usuarios.h productos.h
	$(CC) $(CFLAGS) -c main.c

usuarios.o: usuarios.c usuarios.h
	$(CC) $(CFLAGS) -c usuarios.c

productos.o: productos.c productos.h
	$(CC) $(CFLAGS) -c productos.c


clean:
	rm -f $(TARGET) $(OBJS) *.s