#include <stdio.h>

long factorial(long n); // assembly function prototype

int main() {
    long num;
    printf("Enter a number: ");
    scanf("%ld", &num);

    long result = factorial(num);
    printf("Factorial of %ld is %ld\n", num, result);

    return 0;
}