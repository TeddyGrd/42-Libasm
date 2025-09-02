#include "include/libasm.h"

int main(void)
{
    char buf1[64], buf2[64];
    const char *src = "coucou je suis un test";

    printf("ft_strlen(%s) = %zu\n", src, ft_strlen(src));
    printf("strlen(%s) = %zu\n", src, strlen(src));
    
    printf("ft_strcpy ret=%p | ours=%s\n", (void*)ft_strcpy(buf1, src), buf1);
    printf("strcpy ref=%p | ref =%s\n", (void*)strcpy(buf2, src), buf2);

    return (0);
}