#include <stdio.h>
int fib(int a)
{
    if (a == 0)
    {
        a = 0;
    }
    else if (a == 1)
    {
        a = 1;
    }
    else
    {
        a = fib(a - 1) + fib(a - 2);
    }
    return a;
}
int main()
{
    int i;
    int a;
    i = 0;
    while (i < 11)
    {
        a = fib(i);
        printf("fib %d = %d\n", i, a);
        i = i + 1;
    }
    return 0;
}