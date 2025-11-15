#include <stdio.h>
#include <stdlib.h> // Para malloc
#include <string.h> // Para strcmp
#include "productos.h"

int cargar_productos(const char* nombre_archivo, Producto** inventario) {
    FILE* f = fopen(nombre_archivo, "r");
    if (f == NULL) {
        perror("Error al abrir producto.txt");
        return 0;
    }

    int num_productos = 0;
    char linea[256];
    while (fgets(linea, sizeof(linea), f) != NULL) {
        num_productos++;
    }

    *inventario = (Producto*)malloc(num_productos * sizeof(Producto));
    if (*inventario == NULL) {
        printf("Error al reservar memoria para productos\n");
        fclose(f);
        return 0;
    }

    rewind(f);
    int i = 0;
    while (i < num_productos &&
        fscanf(f, "%[^,],%[^,],%d,%lf,%lf\n", 
                (*inventario)[i].codigo, 
                (*inventario)[i].nombre, 
                &(*inventario)[i].cantidad, 
                &(*inventario)[i].costo, 
                &(*inventario)[i].precio_venta) == 5) {
        i++;
    }

    fclose(f);
    return num_productos;
}

void guardar_productos(const char* nombre_archivo, Producto* inventario, int num_productos) {
    FILE* f = fopen(nombre_archivo, "w"); // "w" para sobrescribir el archivo
    if (f == NULL) {
        perror("Error al guardar en producto.txt");
        return;
    }

    for (int i = 0; i < num_productos; i++) {
        fprintf(f, "%s,%s,%d,%.2f,%.2f\n", 
                inventario[i].codigo, 
                inventario[i].nombre, 
                inventario[i].cantidad, 
                inventario[i].costo, 
                inventario[i].precio_venta);
    }

    fclose(f);
}

Producto* buscar_producto(Producto* inventario, int num_productos, const char* codigo) {
    for (int i = 0; i < num_productos; i++) {
        if (strcmp(inventario[i].codigo, codigo) == 0) {
            return &inventario[i]; // Devuelve la dirección del producto encontrado
        }
    }
    return NULL; // No encontrado
}

int obtener_siguiente_factura(const char* nombre_archivo) {
    FILE* f = fopen(nombre_archivo, "r");
    if (f == NULL) {
        // Si el archivo no existe, esta es la primera factura
        return 1001; // Empezamos en 1001 (o el número que quieras)
    }

    char linea[256];
    char ultima_linea[256] = "";
    
    // Leer hasta el final para obtener la última línea
    while (fgets(linea, sizeof(linea), f) != NULL) {
        strcpy(ultima_linea, linea);
    }
    fclose(f);

    if (strlen(ultima_linea) == 0) {
        // El archivo estaba vacío
        return 1001;
    }

    int ultimo_num_factura;
    // sscanf lee de una cadena (la última línea)
    // Leemos solo el primer número entero
    if (sscanf(ultima_linea, "%d,", &ultimo_num_factura) == 1) {
        return ultimo_num_factura + 1; // El siguiente número
    } else {
        // Hubo un error, pero el archivo no estaba vacío
        return 1001;
    }
}