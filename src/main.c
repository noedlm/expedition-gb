#include <gb/gb.h>

/*
 * Expedition GB — minimal ROM loop.
 * Build produces expedition-gb.gb (same binary runs in mGBA, RetroArch/Delta, flash carts).
 */
void main(void)
{
    DISPLAY_ON;

    while (1)
    {
        /* Read pads once per frame; replace with game logic later. */
        (void)joypad();

        /* Wait for vertical blank (~60 Hz on DMG). */
        vsync();
    }
}
