#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int n = 10;
    int *arr = malloc(n * sizeof(int));
    if (arr == NULL) return 1;

    long sum = 0;
    for (int i = 0; i < n; i++) {
        arr[i] = i * i;
        sum += arr[i];
    }
    printf("Сума квадратів 0..%d = %ld\n", n - 1, sum);

    // free(arr);   // навмисно забули звільнити пам'ять -> витік
    return 0;
}
