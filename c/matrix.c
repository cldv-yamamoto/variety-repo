#include <stdio.h>

#define N 3

static void multiply(const int a[N][N], const int b[N][N], int out[N][N]) {
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++) {
            out[i][j] = 0;
            for (int k = 0; k < N; k++) out[i][j] += a[i][k] * b[k][j];
        }
}

int main(void) {
    int a[N][N] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int id[N][N] = {{2, 0, 0}, {0, 2, 0}, {0, 0, 2}};
    int r[N][N];
    multiply(a, id, r);
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) printf("%4d", r[i][j]);
        putchar('\n');
    }
    return 0;
}
