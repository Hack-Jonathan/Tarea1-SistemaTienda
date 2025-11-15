#ifndef USUARIOS_H
#define USUARIOS_H

// Estructura para un vendedor
typedef struct {
    char usuario[30];
    char clave[30];
    char nombre[100];
} Vendedor;

/**
 * Carga los vendedores desde vendedores.txt en un arreglo dinámico.
 * @param nombre_archivo El nombre del archivo a leer.
 * @param lista_vendedores Un puntero al puntero donde se guardará la lista.
 * @return La cantidad de vendedores leídos.
 */
int cargar_usuarios(const char* nombre_archivo, Vendedor** lista_vendedores);

/**
 * Verifica si un usuario y clave existen en la lista.
 * @return 1 si es correcto, 0 si no.
 */
int verificar_login(Vendedor* lista_vendedores, int num_vendedores, const char* user, const char* pass);

#endif