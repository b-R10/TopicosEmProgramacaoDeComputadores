#include <stdio.h>

int calcular_mdc(int a, int b) {
    while (b != 0) {
        int r = a % b;
        a = b;
        b = r;
    }
    return a;
}

int main() {
    int num1, num2;

    printf("Digite dois inteiros positivos: ");
    if (scanf("%d %d", &num1, &num2) != 2 || num1 <= 0 || num2 <= 0) {
        printf("Por favor, insira apenas numeros positivos.\n");
        return 1;
    }

    int mdc = calcular_mdc(num1, num2);
    // Evita estouro de memoria dividindo antes de multiplicar
    int mmc = (num1 / mdc) * num2; 

    printf("MDC(%d, %d) = %d\n", num1, num2, mdc);
    printf("MMC(%d, %d) = %d\n", num1, num2, mmc);

    return 0;
}
