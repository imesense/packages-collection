#include <stdio.h>
#include <string.h>

#include <vorbis/codec.h>
#include <vorbis/vorbisenc.h>
#include <vorbis/vorbisfile.h>

int main(void)
{
    const char *version = vorbis_version_string();
    if (version == NULL || version[0] == '\0')
    {
        fprintf(stderr, "vorbis_version_string() failed\n");
        return 1;
    }

    vorbis_info info;
    vorbis_info_init(&info);
    if (vorbis_encode_init_vbr(&info, 2, 44100, 0.5f) != 0)
    {
        fprintf(stderr, "vorbis_encode_init_vbr() failed\n");
        vorbis_info_clear(&info);
        return 1;
    }
    vorbis_info_clear(&info);

    OggVorbis_File vf;
    memset(&vf, 0, sizeof(vf));
    if (ov_fopen("vorbis-test-missing-file.ogg", &vf) == 0)
    {
        fprintf(stderr, "ov_fopen() unexpectedly opened a missing file\n");
        ov_clear(&vf);
        return 1;
    }

    printf("libvorbis %s initialized successfully\n", version);
    return 0;
}
