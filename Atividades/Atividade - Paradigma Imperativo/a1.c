#include <stdio.h>
#include <stdlib.h>

int main() {
    int n, count = 0;

    printf("Digite a quantidade de numeros (n): ");
    if (scanf("%d", &n) != 1 || n <= 0) return 1;

    int *vetor = (int *)malloc(n * sizeof(int));
    
    printf("Digite os %d numeros:\n", n);
    for (int i = 0; i < n; i++) {
        scanf("%d", &vetor[i]);
    }

    printf("\nNumeros pares encontrados: ");
    for (int i = 0; i < n; i++) {
        if (vetor[i] % 2 == 0) {
            printf("%d ", vetor[i]);
            count++;
        }
    }
    
    printf("\nTotal de numeros pares: %d\n", count);

    free(vetor);
    return 0;
}
