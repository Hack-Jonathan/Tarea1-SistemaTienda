#include <stdio.h>
#include <stdlib.h> // Para malloc y free
#include <string.h> // Para strcmp
#include "usuarios.h"

int cargar_usuarios(const char* nombre_archivo, Vendedor** lista_vendedores) {
    FILE* f = fopen(nombre_archivo, "r");
    if (f == NULL) {
        perror("Error al abrir vendedores.txt");
        return 0;
    }

    int num_usuarios = 0;
    char linea[200];
    // 1. Contar líneas para saber cuánta memoria reservar
    while (fgets(linea, sizeof(linea), f) != NULL) {
        num_usuarios++;
    }

    // 2. Reservar memoria dinámica
    *lista_vendedores = (Vendedor*)malloc(num_usuarios * sizeof(Vendedor));
    if (*lista_vendedores == NULL) {
        printf("Error al reservar memoria para usuarios\n");
        fclose(f);
        return 0;
    }

    // 3. Volver al inicio del archivo y leer los datos
    rewind(f);
    int i = 0;
    // Usamos fscanf para leer con formato CSV (separado por comas)
    while (i < num_usuarios && 
        fscanf(f, "%[^,],%[^,],%[^\n]\n", 
                (*lista_vendedores)[i].usuario, 
                (*lista_vendedores)[i].clave, 
                (*lista_vendedores)[i].nombre) == 3) {
        i++;
    }

    fclose(f);
    return num_usuarios;
}

int verificar_login(Vendedor* lista_vendedores, int num_vendedores, const char* user, const char* pass) {
    for (int i = 0; i < num_vendedores; i++) {
        // strcmp devuelve 0 si las cadenas son iguales
        if (strcmp(lista_vendedores[i].usuario, user) == 0 && 
            strcmp(lista_vendedores[i].clave, pass) == 0) {
            return 1; // ¡Encontrado!
        }
    }
    return 0; // No encontrado
}