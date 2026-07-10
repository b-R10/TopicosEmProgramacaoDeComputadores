#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <float.h>

typedef struct {
    double x;
    double y;
    double z;
} Ponto;

double calcular_distancia(Ponto p1, Ponto p2) {
    return sqrt(pow(p1.x - p2.x, 2) + pow(p1.y - p2.y, 2) + pow(p1.z - p2.z, 2));
}

int main() {
    int n;

    printf("Digite a quantidade de pontos (n >= 2): ");
    if (scanf("%d", &n) != 1 || n < 2) {
        printf("E necessario fornecer pelo menos 2 pontos.\n");
        return 1;
    }

    Ponto *pontos = (Ponto *)malloc(n * sizeof(Ponto));

    printf("Digite as coordenadas x, y, z de cada ponto:\n");
    for (int i = 0; i < n; i++) {
        printf("Ponto %d: ", i + 1);
        scanf("%lf %lf %lf", &pontos[i].x, &pontos[i].y, &pontos[i].z);
    }

    double menor_distancia = DBL_MAX; 
    int p_index1 = 0, p_index2 = 0;

    // Compara todos os pares sem repetir combinacoes
    for (int i = 0; i < n - 1; i++) {
        for (int j = i + 1; j < n; j++) {
            double dist = calcular_distancia(pontos[i], pontos[j]);
            if (dist < menor_distancia) {
                menor_distancia = dist;
                p_index1 = i + 1;
                p_index2 = j + 1;
            }
        }
    }

    printf("\nA menor distancia e: %.4f (entre Ponto %d e Ponto %d)\n", menor_distancia, p_index1, p_index2);

    free(pontos);
    return 0;
}
