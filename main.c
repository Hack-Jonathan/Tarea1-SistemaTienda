#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>     // Para la fecha
#include "usuarios.h"
#include "productos.h"

// --- Constantes para los archivos ---
#define ARCHIVO_VENDEDORES "vendedores.txt"
#define ARCHIVO_PRODUCTOS "producto.txt"
#define ARCHIVO_VENTAS "ventas.txt"

// --- Estructura para el "Carrito de Compras" ---
typedef struct {
    Producto* producto; // Puntero al producto en el inventario
    int cantidad_vendida;
} ItemVenta;


int main() {
    Vendedor* vendedores = NULL;
    Producto* inventario = NULL;
    int num_vendedores = 0;
    int num_productos = 0;

    // --- 1. Cargar Datos Iniciales ---
    num_vendedores = cargar_usuarios(ARCHIVO_VENDEDORES, &vendedores);
    num_productos = cargar_productos(ARCHIVO_PRODUCTOS, &inventario);

    if (num_vendedores == 0 || num_productos == 0) {
        printf("Error: No se pudieron cargar los archivos de datos. Saliendo.\n");
        return -1;
    }

    // --- 2. Proceso de Login ---
    int intentos = 0;
    int logueado = 0;
    char usuario[30], clave[30];

    printf("--- Sistema de Ventas de Electronica ---\n");
    while (intentos < 3 && !logueado) {
        printf("Usuario: ");
        scanf("%s", usuario);
        printf("Clave: ");
        scanf("%s", clave);

        if (verificar_login(vendedores, num_vendedores, usuario, clave)) {
            logueado = 1;
            printf("¡Bienvenido!\n");
        } else {
            intentos++;
            printf("Usuario o clave incorrecta. Intentos restantes: %d\n", 3 - intentos);
        }
    }

    if (!logueado) {
        printf("Se superó el número de intentos. El sistema se cerrará.\n");
        // Liberar memoria antes de salir
        free(vendedores);
        free(inventario);
        return 0;
    }

    // --- 3. Proceso de Venta (si el login fue exitoso) ---
    char registrar_otra_venta = 's';
    while(registrar_otra_venta == 's' || registrar_otra_venta == 'S') {

        int num_factura = obtener_siguiente_factura(ARCHIVO_VENTAS);
        
        // Obtener fecha actual
        char fecha_actual[11]; // aaaa-mm-dd
        time_t t = time(NULL);
        struct tm tm = *localtime(&t);
        sprintf(fecha_actual, "%d-%02d-%02d", tm.tm_year + 1900, tm.tm_mon + 1, tm.tm_mday);

        printf("\n--- REGISTRANDO VENTA --- \n");
        printf("Factura Nro: %d\n", num_factura);
        printf("Fecha: %s\n", fecha_actual);

        ItemVenta carrito[50]; // Un carrito puede tener hasta 50 items diferentes
        int num_items_carrito = 0;
        char agregar_otro_producto = 's';
        double total_factura = 0.0;

        while (agregar_otro_producto == 's' || agregar_otro_producto == 'S') {
            char cod_producto[20];
            int cantidad_vender = 0;

            printf("Ingrese codigo del producto: ");
            scanf("%s", cod_producto);

            Producto* prod_encontrado = buscar_producto(inventario, num_productos, cod_producto);

            if (prod_encontrado == NULL) {
                printf("Error: Producto no existe.\n");
                continue; // Vuelve al inicio del bucle de "agregar producto"
            }

            printf("Producto: %s\n", prod_encontrado->nombre);
            printf("Disponibles: %d\n", prod_encontrado->cantidad);
            printf("Cantidad a vender: ");
            scanf("%d", &cantidad_vender);

            // Validar inventario
            if (cantidad_vender <= 0 || cantidad_vender > prod_encontrado->cantidad) {
                printf("Error: Cantidad no valida o no hay inventario suficiente.\n");
                continue;
            }

            // Agregar al carrito
            carrito[num_items_carrito].producto = prod_encontrado;
            carrito[num_items_carrito].cantidad_vendida = cantidad_vender;
            num_items_carrito++;

            printf("...Producto agregado al carrito.\n");
            printf("¿Desea agregar otro producto? (s/n): ");
            scanf(" %c", &agregar_otro_producto);
        }

        // --- 4. Mostrar Pre-Factura y Confirmar ---
        if (num_items_carrito > 0) {
            printf("\n--- DETALLE DE FACTURA Nro: %d ---\n", num_factura);
            printf("Cant. \tProducto \t\tP. Unit \tTotal\n");
            printf("----------------------------------------------------------\n");
            
            total_factura = 0.0;
            for (int i = 0; i < num_items_carrito; i++) {
                double total_item = carrito[i].producto->precio_venta * carrito[i].cantidad_vendida;
                printf("%d \t%s \t%.2f \t\t%.2f\n", 
                    carrito[i].cantidad_vendida,
                    carrito[i].producto->nombre,
                    carrito[i].producto->precio_venta,
                    total_item);
                total_factura += total_item;
            }
            printf("----------------------------------------------------------\n");
            printf("TOTAL A PAGAR: %.2f\n", total_factura);

            char confirmar_venta = 'n';
            printf("\n¿Confirma la venta? (s/n): ");
            scanf(" %c", &confirmar_venta);

            // --- 5. Guardar Venta y Actualizar Inventario ---
            if (confirmar_venta == 's' || confirmar_venta == 'S') {
                FILE* f_ventas = fopen(ARCHIVO_VENTAS, "a"); // "a" para "append" (añadir al final)
                if (f_ventas == NULL) {
                    perror("Error al abrir ventas.txt");
                } else {
                    for (int i = 0; i < num_items_carrito; i++) {
                        // 1. Reducir el inventario (en memoria)
                        carrito[i].producto->cantidad -= carrito[i].cantidad_vendida;

                        // 2. Registrar en ventas.txt
                        fprintf(f_ventas, "%d,%s,%s,%d,%.2f,%.2f,%s\n",
                                num_factura,
                                carrito[i].producto->codigo,
                                carrito[i].producto->nombre,
                                carrito[i].cantidad_vendida,
                                carrito[i].producto->costo,
                                carrito[i].producto->precio_venta,
                                fecha_actual);
                    }
                    fclose(f_ventas);

                    // 3. Guardar el inventario actualizado (de memoria a disco)
                    guardar_productos(ARCHIVO_PRODUCTOS, inventario, num_productos);
                    printf("¡Venta registrada y inventario actualizado con exito!\n");
                }
            } else {
                printf("Venta cancelada.\n");
            }
        } else {
            printf("No se agregaron productos. Venta cancelada.\n");
        }
        
        printf("\n¿Desea registrar una nueva venta? (s/n): ");
        scanf(" %c", &registrar_otra_venta);
    }

    // --- 6. Liberar Memoria y Salir ---
    printf("Cerrando sistema. ¡Adios!\n");
    free(vendedores);
    free(inventario);

    return 0;
}