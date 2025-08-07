#include <stdio.h>
int main()
{
    char str[5];
    str[0] = '\'';
    str[1] = '\\';
    str[2] = '\n';
    str[3] = 'a';
    str[4] = '\0';
    printf("escape characters : %s\n", str);
    return 0;
}