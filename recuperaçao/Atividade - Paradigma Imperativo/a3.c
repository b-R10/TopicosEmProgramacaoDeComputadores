#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

bool eh_primo(int num) {
    if (num <= 1) return false;
    if (num == 2) return true;
    if (num % 2 == 0) return false;
    
    for (int i = 3; i * i <= num; i += 2) {
        if (num % i == 0) return false;
    }
    return true;
}

int main() {
    int n, num, total_primos = 0;

    printf("Digite a quantidade de numeros (n): ");
    if (scanf("%d", &n) != 1 || n <= 0) return 1;

    printf("Digite os %d numeros inteiros positivos:\n", n);
    for (int i = 0; i < n; i++) {
        scanf("%d", &num);
        if (eh_primo(num)) {
            total_primos++;
        }
    }

    printf("Quantidade de numeros primos: %d\n", total_primos);
    return 0;
}
