Usage = global.CamUp + global.Doors[0] + global.Doors[1] + global.Flashlight + global.Fan;
image_xscale = -1;
y = BaseY;

if (array_contains(global.GuardParameters.energy_usage_tools, 0))
    Usage -= global.Fan;  

if (array_contains(global.GuardParameters.energy_usage_tools, 1))
    Usage -= global.Flashlight;

if (array_contains(global.GuardParameters.energy_usage_tools, 2) || array_contains(global.GuardParameters.energy_usage_tools, 4))
    Usage -= global.Doors[0];

if (array_contains(global.GuardParameters.energy_usage_tools, 3) || array_contains(global.GuardParameters.energy_usage_tools, 4))
    Usage -= global.Doors[1];    

if (array_contains(global.GuardParameters.energy_usage_tools, 5))
    Usage -= global.CamUp;


if (((place_meeting(x, y, o3DMouse) && mouse_check_button_pressed(mb_left) && (o3DMouse.x >= 1344) == image_index) || (ForcedOpen && !Open)) && !global.PanelUp && !global.CamUp && global.TurnedAround && !array_contains(global.GuardParameters.disabled_tools, 7))
{
    Open = true;
    audio_play_sound(sfxBlindsOpen, 3, false);
}

if (Open && (!mouse_check_button(mb_left) || !global.TurnedAround) && !ForcedOpen)
{
    Open = false;
    audio_play_sound(sfxBlindsClose, 3, false);
}

if (Open)
{
    BlindStretch += ((0.85 - BlindStretch) / 5);
    
    if (guard_ability(UnknownEnum.Value_18)  || guard_ability(UnknownEnum.Value_29) || global.GuardParameters.string_mechanic || array_contains(global.GuardParameters.temperature_tools, 7))
        global.Temperature -= ((oCamera.FanSpeed * 8) / 60);

    if (array_contains(global.GuardParameters.energy_tools, 7))
        global.Power += min((10 * (2 - Usage)) / 60, max(0, MaxPower - global.Power));
}
else
{
    BlindStretch += ((0 - BlindStretch) / 5);
}

y = BaseY - (BlindStretch * 155);
FullyClosed = round(BlindStretch * 100) == 0;
ForcedOpen = false;

enum UnknownEnum
{
    Value_18 = 18,
    Value_29 = 29
}
