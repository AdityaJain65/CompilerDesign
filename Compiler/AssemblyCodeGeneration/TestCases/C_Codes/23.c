#include <stdio.h>

int globless;
int even;

int updIndex()
{
    globless = globless + 1;
    if (globless == (globless / 2) * 2)
    {
        even = even + 1;
    }
    return even;
}
int main()
{
    char string1[10];
    char string2[20];

    globless = 0;
    even = 0;
    while (even < 9)
    {
        string1[even] = 'a';
        printf("string1[%d]=%c\n", even, 'a');
        int b = even;
        int a = updIndex();
        string2[18 - b] = string1[a];
        printf("string2[%d]=string1[%d]\n", 18 - b, a);
        string2[even] = 'b';
        printf("string2[%d]=%c\n", even, 'b');
    }
    string2[9] = 'c';
    string1[9] = '\0';
    string2[19] = '\0';

    printf("%s\n", string1);
    printf("%s\n", string2);
    return 0;
}