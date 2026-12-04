if (!character_active(ID))
    exit;

draw_on_cam(CurrentCam, function()
{
    draw_sprite(SPRITE_Cameras, min(Stage, 8), 0, 0);
});
