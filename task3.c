#include <stdio.h>
#include <stddef.h>

// Рахує символ c у підрядку s[start .. start+len), рядок не змінюється
int count_char(const char *s, size_t start, size_t len, char c) {
    int cnt = 0;
    for (size_t i = start; i < start + len; i++)
        if (s[i] == c) cnt++;
    return cnt;
}

int main(void) {
    const char *text = "hello, world";   // 12 символів
    printf("'l' у \"hello\": %d\n", count_char(text, 0, 5, 'l'));
    printf("'l' у \"world\": %d\n", count_char(text, 7, 5, 'l'));

    // Вихід за межі: просимо 100 символів, а їх лише 12
    printf("За межами рядка: %d\n", count_char(text, 7, 100, 'l'));
    return 0;
}
