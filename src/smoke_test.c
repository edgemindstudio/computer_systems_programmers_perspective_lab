#include <stdio.h>
#include <stdlib.h>

static int square(const int value)
{
    return value * value;
}

int main(void)
{
    const int input = 7;
    const int result = square(input);

    printf("Computer Systems Laboratory\n");
    printf("Input: %d\n", input);
    printf("Square: %d\n", result);

    return EXIT_SUCCESS;
}
