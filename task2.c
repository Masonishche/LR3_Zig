#include <stdio.h>
#include <limits.h>

// Повертає 0 - успіх, -1 - ділення на нуль, -2 - переповнення
int safe_div(int a, int b, int *result) {
    if (b == 0) return -1;
    if (a == INT_MIN && b == -1) return -2;
    *result = a / b;
    return 0;
}

int main(void) {
    int r;
    if (safe_div(10, 2, &r) == 0)
        printf("10 / 2 = %d\n", r);

    int x;                 // змінна не ініціалізована
    safe_div(10, 0, &x);   // програміст забув перевірити код помилки
    printf("10 / 0 = %d (сміття в пам'яті!)\n", x);
    return 0;
}
