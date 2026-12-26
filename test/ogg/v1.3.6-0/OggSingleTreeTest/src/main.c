#include <stdio.h>

#include <ogg/ogg.h>

int main(void)
{
    ogg_sync_state sync;
    if (ogg_sync_init(&sync) != 0)
    {
        fprintf(stderr, "ogg_sync_init() failed\n");
        return 1;
    }

    ogg_sync_clear(&sync);

    printf("libogg initialized successfully\n");
    return 0;
}
