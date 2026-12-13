#include <stdio.h>

#define MAX(a, b) ((a) > (b) ? (a) : (b))

int main(void) {
    int i = 5, j = 3;
    int m = MAX(i++, j++);
    // Очікуємо: m = 5, i = 6, j = 4
    printf("MAX(i++, j++) = %d, i = %d, j = %d\n", m, i, j);

    double d = MAX(2.5, 3);   // різні типи змішуються без попередження
    printf("MAX(2.5, 3) = %.1f\n", d);
    return 0;
}
