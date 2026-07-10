#include <stdio.h>
#include <stdlib.h>

int main() {
    int n;

    printf("Digite a quantidade de numeros (n): ");
    if (scanf("%d", &n) != 1 || n <= 0) return 1;

    int *vetor = (int *)malloc(n * sizeof(int));

    printf("Digite os %d numeros:\n", n);
    for (int i = 0; i < n; i++) {
        scanf("%d", &vetor[i]);
    }

    printf("\nSequencia em ordem inversa:\n");
    for (int i = n - 1; i >= 0; i--) {
        printf("%d ", vetor[i]);
    }
    printf("\n");

    free(vetor);
    return 0;
}
