#ifndef PRODUCTOS_H
#define PRODUCTOS_H

// Estructura para un producto
typedef struct {
    char codigo[20];
    char nombre[100];
    int cantidad;
    double costo;
    double precio_venta;
} Producto;

/**
 * Carga los productos desde producto.txt en un arreglo dinámico.
 * @return La cantidad de productos leídos.
 */
int cargar_productos(const char* nombre_archivo, Producto** inventario);

/**
 * Guarda el inventario actualizado (después de una venta) en producto.txt.
 */
void guardar_productos(const char* nombre_archivo, Producto* inventario, int num_productos);

/**
 * Busca un producto por su código en el inventario.
 * @return Un puntero al producto si lo encuentra, o NULL si no.
 */
Producto* buscar_producto(Producto* inventario, int num_productos, const char* codigo);

/**
 * Lee ventas.txt para encontrar el último número de factura y devuelve el siguiente.
 * @return El número para la nueva factura.
 */
int obtener_siguiente_factura(const char* nombre_archivo);

#endif