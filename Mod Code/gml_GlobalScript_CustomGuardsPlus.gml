function get_guard_property(arg0, arg1, arg2 = global.Guard, arg3 = false)
{
    var filename = working_directory + "addons/" + guard_name(arg2) + (arg3 ? "/SPOILERS/spoiler_" : "/") + "properties.txt";
    
    try
    {
        if (file_find_first(filename, 0) != "")
        {
            var _buffer = buffer_load(filename);
            var _string = buffer_read(_buffer, buffer_string);
            buffer_delete(_buffer);
            var properties = json_parse(_string);
            
            if (variable_struct_exists(properties, arg0))
                return variable_struct_get(properties, arg0);
            else
                return arg1;
        }
        else
        {
            return arg1;
        }
    }
    catch (_exception)
    {
        show_message("ERROR trying to parse " + string(filename));
    }
}

function can_play_dialogue(arg0, arg1 = global.Guard)
{
    var filename = working_directory + "addons/" + guard_name(arg1) + arg0;
    return file_find_first(filename, 0) != "";
}

function read_custom_dialogue_escape(arg0, arg1 = "DIALOGUE", arg2, arg3, arg4 = global.Guard)
{
    arg0 = "/" + arg0;
    var Import = import_dialogue(arg4, arg0);
    
    if (can_play_dialogue(arg0, arg4) && variable_struct_exists(Import, arg1))
    {
        var Struct = variable_struct_get(Import, arg1);
        read_script(Struct, arg3);
        return true;
    }
    else
    {
        show_debug_message("Dialogue could not be played!");
        return false;
    }
}

function read_custom_dialogue(arg0, arg1 = "DIALOGUE", arg2, arg3, arg4 = global.Guard)
{
    if (!read_custom_dialogue_escape(arg0, arg1, arg2, arg3, arg4))
        read_script(arg2, arg3);
}

function read_custom_dialogue_backup(arg0, arg1 = "DIALOGUE", arg2 = "GENERIC", arg3, arg4, arg5 = global.Guard)
{
    arg0 = "/" + arg0;
    var Import = import_dialogue(arg5, arg0);
    
    if (can_play_dialogue(arg0, arg5) && variable_struct_exists(Import, arg1))
    {
        var Struct = variable_struct_get(Import, arg1);
        read_script(Struct, arg4);
    }
    else if (can_play_dialogue(arg0, arg5) && variable_struct_exists(Import, arg2))
    {
        var Struct = variable_struct_get(Import, arg2);
        read_script(Struct, arg4);
    }
    else
    {
        show_debug_message("Dialogue could not be played!");
        read_script(arg3, arg4);
    }
}

function handle_line(arg0, arg1)
{
    if (!is_array(arg0) || array_length(arg0) < 1)
        exit;
    
    switch (arg0[0])
    {
        case "_skip":
            Skip[TextPageNumber] = true;
            break;
        
        case "_delay":
            Delay[TextPageNumber] = real(arg0[1]);
            break;
        
        case "_effect":
            text_effect(real(arg0[1]), real(arg0[2]), string(arg0[3]));
            break;
        
        case "_lock":
            Lock[TextPageNumber] = true;
            break;
        
        case "_hide":
            Hide[TextPageNumber - 1] = true;
            break;
        
        case "_buffer":
            Skip[TextPageNumber] = true;
            add_page(" ", "");
            break;
        
        case "_split":
            var Value = bool(arg0[1]) ? variable_instance_get(global, arg0[2]) : (variable_struct_exists(arg1, arg0[2]) ? variable_struct_get(arg1, arg0[2]) : undefined);
            var Index = (Value == arg0[3]) ? 4 : 5;
            var CurrentText = arg0[Index];
            
            for (var i = 0; i < array_length(CurrentText); i++)
                handle_line(CurrentText[i], arg1);
            
            break;
        
        case "_func":
            CGPFunction[TextPageNumber][0] = function(arg0)
            {
                for (var i = 0; i < array_length(arg0); i++)
                    handle_func(arg0[i]);
            };
            
            CGPFunction[TextPageNumber][1] = arg0[1];
            break;
        
        case "_money":
            var defaultMoneyScript = [["_delay", 120], ["_func", [["playSound", "sfxPhoneRing", 10, true]]], ["...Seems like something else has come up.", ""], ["_func", [["stopSound", "sfxPhoneRing"], ["playSound", "sfxPhonePickup", 10, false]]], ["_delay", 120], ["WAAAAAAAAAAHH!!", "The Boss"], ["_effect", 0, 99, "Shake"], ["_func", [["playMusic", "musMidnight_TheBoss", 0.5]]], ["I've been SCAMMED! SWINDLED! HOODWINKED!", "The Boss"], ["_effect", 10, 99, "Shake"], ["When were you gonna tell me about these files, huh!?", "The Boss"], ["...What!? Don't tell me you don't know what I'm talking about!", "The Boss"], ["The ones I found in your office, you stooge! I took a look through them, and as it turns out...", "The Boss"], ["Those jerks who sold me the company were hiding MILLIONS in property RIGHT UNDER MY NOSE!", "The Boss"], ["Look, you're the only chump I can trust with this, so shut your trap and listen up!", "The Boss"], ["According to these files, there's a secret bunker out there in the middle of the woods.", "The Boss"], ["And, more importantly...the place is stuffed to the brim with animatronics that could make me RRRRRRRICH!!", "The Boss"], ["_effect", 94, 128, "Shake"], ["_split", false, "IsGoodOrEvil", false, [["...What? You just wanna go home?", "The Boss"], ["Grrr...FINE! I'll sweeten the deal.", "The Boss"], ["If you do this for me, I'll take you out to a steakhouse I like. My treat!", "The Boss"], ["...Huh? It's a deal?", "The Boss"], ["Wahaha, excellent! I knew I could count on you.", "The Boss"], ["Now MOVE IT!! Time is money!", "The Boss"], ["_effect", 4, 13, "Shake"]], [["I need you to crawl down there and retrieve those bots! And it better be NOW!", "The Boss"], ["...Oh, and if you do, I'll, uh...take you out to dinner or something. My treat!", "The Boss"], ["I BETTER see you there!", "The Boss"]]], ["_delay", 120], ["_func", [["stopSound", "musMidnight_TheBoss"], ["playSound", "sfxPhonePickup", 10, false]]], ["_split", false, "IsGoodOrEvil", true, [["...Well, you can't do two things at once. You've got a choice to make here.", ""], ["Who will you along with?", ""], ["_option", ["Help the Boss", "ChoiceConfirm_Money"]], ["_split", false, "IsGood", true, [["_option", ["Help Michael", "ChoiceConfirm_Good"]]], [["_option", ["Help the Rabbit", "ChoiceConfirm_Evil"]]]]], [["...Seems your work isn't over quite yet.", ""], ["Time to see what awaits you in the Faz-bunker.", ""], ["_func", [["salvage"]]]]]];
            read_custom_dialogue("SPOILERS/dialogue/cutscene_Midnight_Night5_Money.txt", "DIALOGUE", defaultMoneyScript, arg1);
            break;
        
        case "_prescripted_sequence":
            switch (arg0[1])
            {
                case "mci":
                    read_script([["_delay", 240], ["_func", [["fadeMusic", "musMidnight_Vanny", 0, 3], ["setObjectDepth", "oTextBox", -5], ["fadeOut", 3]]], ["_buffer"], ["_hide"], ["_func", [["setObject", "oTextBox", "TextBoxSprite", [true, "sNOTHING"]], ["setObject", "oFadeMachine", "FadeBox", [false, false]], ["setObject", "oTalksprite", "visible", [false, false]], ["setObject", "oMidnightCutscene", "sprite_index", [true, "sNOTHING"]], ["addObject", "oMCICutscene", [0, 0, oTextBox.depth + 1]], ["playMusic", "mus_MCICutscene", 1]]], ["So, this place...", ""], ["Pretty run down these days, huh?", ""], ["...But that wasn't always the case.", ""], ["_func", [["setObject", "oMCICutscene", "FadeTarget", [false, 1]]]], ["Back in the 80's? Gosh, Freddy's was the place to BE!", ""], ["Everyone and their grandmother wanted to hang out here! If you were a kid, you wouldn't be caught dead anywhere else!", ""], ["_func", [["setObject", "oMCICutscene", "FadeTarget", [false, 0]]]], ["...Er, well, you get what I mean. Kids loved this place. I'm sure you can imagine how big the crowds were here.", ""], ["But among those happy crowds, there were a few kids who...weren't so happy.", ""], ["_func", [["setObject", "oMCICutscene", "CurrentSlide", [false, 1]], ["setObject", "oMCICutscene", "FadeTarget", [false, 1]]]], ["The lonely ones. The ones who had trouble making friends.", ""], ["There they sat, far away from the crowds, all on their own, all sad and lonely.", ""], ["Until one day....", ""], ["_func", [["setObject", "oMCICutscene", "CurrentSlide", [false, 2]]]], ["...A friend came their way.", ""], ["_func", [["setObject", "oMCICutscene", "CurrentSlide", [false, 3]]]], ["A man. One of the place's performers, actually. He loved putting smiles on kids' faces, so he'd seek out the loneliest ones he could find.", ""], ["_func", [["setObject", "oMCICutscene", "CurrentSlide", [false, 4]]]], ["And - hoo boy, was he good at his job! He'd help them beat the arcade games, sneak them toys from behind the prize corner...stuff like that.", ""], ["And the kids absolutely adored him. I mean, who wouldn't?", ""], ["_func", [["setObject", "oMCICutscene", "FadeTarget", [false, 0]]]], ["...Eventually, those kids' birthdays would come around.", ""], ["Nobody would show up, of course.", ""], ["...That is, except for the man.", ""], ["_func", [["setObject", "oMCICutscene", "FadeTarget", [false, 1]], ["setObject", "oMCICutscene", "CurrentSlide", [false, 5]]]], ["\"Why the long face?\", he'd say. \"Did you not like the gift I got for you?\"", ""], ["\"...Oh, silly me! You must not have found it yet. I should've known!\"", ""], ["\"Here, I'll show you to it! Follow me.\"", ""], ["_func", [["setObject", "oMCICutscene", "CurrentSlide", [false, 6]]]], ["They'd follow along, of course. Who would they be to not trust their best friend?", ""], ["_func", [["setObject", "oMCICutscene", "CurrentSlide", [false, 7]]]], ["He brought them to a back room, in a corner of the pizzeria few ever looked...and fewer ever ventured to.", ""], ["\"Are you ready? Close your eyes!\" he'd say, as he ushered them into the room.", ""], ["_func", [["setObject", "oMCICutscene", "FadeTarget", [false, 0]], ["fadeMusic", "mus_MCICutscene", 0, 2000]]], ["They went in. He followed behind.", ""], ["And just as they opened their eyes...", ""], ["_func", [["addObject", "oSpringtrapSlashCutscene", [0, 0, 1]], ["removeObject", "oMCICutscene"]]], ["_delay", 240], ["...There were four children in total. The police never found any of them.", ""], ["...The police never found the man, either.", ""], ["Do you wanna know the funniest part?", ""], ["That man...", ""], ["_func", [["playSound", "sfxSwoosh", 10, false], ["addObject", "oSpringtrapRevealCutscene", [0, 0, 1]]]], ["_delay", 120], ["He's been right here with you this whole time!", ""], ["_func", [["playSound", "sfxMetalImpact", 10, false], ["stopSound", "mus_MCICutscene"], ["removeObject", "oSpringtrapRevealCutscene"], ["fadeIn", -2], ["setActor", 3], ["setObject", "oTalksprite", "visible", [false, true]], ["setObject", "oMidnightCutscene", "sprite_index", [true, "sParkingLotBG"]]]], ["_delay", 240], ["_buffer"], ["_hide"], ["_func", [["setObject", "oTextBox", "TextBoxSprite", [true, "sTextBox"]], ["fadeMusic", "musMidnight_Vanny", 1, 5000]]], ["_buffer"]]);
                    break;
                
                case "talbert":
                    read_script([["_func", [["switchActor", [2, 1]]]], ["Come to think of it, I wouldn't exactly call YOU charming either. You're BOTH obnoxious.", "White Rabbit"], ["Oh PLEASE! You wouldn't know the first thing about what makes a good manager!", "The Boss"], ["_func", [["switchActor", [5, 0]]]], ["Do either of you have any idea what kinds of decisions I have to make!? Like just last week!", "The Boss"], ["My favorite pizza place jacked up the price on their garlic powder pizza, so I had to fire half my staff to maintain a profit!", "The Boss"], ["_func", [["playSound", "sfxWindyAmbience", 10, true], ["fadeMusic", "sfxWindyAmbience", 1, 10000], ["fadeMusic", "musMidnight_TheBoss", 0, 10000], ["fadeMusic", "voc_tsTheBoss", 0, 10000], ["fadeMusic", "voc_tsMichael", 0, 10000], ["fadeMusic", "voc_tsVanny", 0, 10000], ["fadeMusic", "voc_tsDefault", 0, 10000], ["fadeOut", 10], ["switchActor", [7, 1]]]], ["_skip"], ["_lock"], ["You OWN A PIZZERIA! Can't you just, I dunno, MAKE YOUR OWN!?.", "White Rabbit"], ["_skip"], ["_lock"], ["Oh, please! Have you TRIED the pizza here? I've had motor oil that tasted better!.", "The Boss"], ["_skip"], ["_lock"], ["_func", [["switchActor", [5, 0]]]], ["Oh, angels above, both of you, listen! NONE of you have a single clue what you're getting yourselves into!.", "Hooded Man"], ["_skip"], ["_lock"], ["_func", [["switchActor", [2, 1]]]], ["What did he say about motor oil?.", "White Rabbit"], ["_skip"], ["_lock"], ["Like I said, difficult decisions! You have no IDEA how expensive fast food is these days!.", "The Boss"], ["_delay", 120], ["_buffer"], ["_func", [["setObject", "oTextBox", "TextBoxSprite", [true, "sNOTHING"]], ["setObject", "oFadeMachine", "FadeBox", [false, false]], ["destroyObject", "oTalksprite"], ["setObject", "oMidnightCutscene", "sprite_index", [true, "sNOTHING"]], ["fadeMusic", "sfxWindyAmbience", 0.25, 0], ["stopSound", "musMidnight_TheBoss"], ["fadeMusic", "musMidnight_TheBoss", 0.5, 0], ["fadeMusic", "voc_tsTheBoss", 1, 0], ["fadeMusic", "voc_tsMichael", 1, 0], ["fadeMusic", "voc_tsVanny", 1, 0], ["fadeMusic", "voc_tsDefault", 1, 0]]]]);
            }
            
            break;
        
        case "_option":
            add_option(arg0[1][0], arg0[1][1]);
            break;
        
        default:
            if (array_length(arg0) > 1)
                add_page(arg0[0], arg0[1]);
            else
                add_page(arg0[0], "");
            
            break;
    }
}

function handle_func(arg0)
{
    switch (arg0[0])
    {
        case "addObject":
            instance_create_depth(arg0[2][0], arg0[2][1], oTextBox.depth + 1, asset_get_index(arg0[1]));
            break;
        
        case "setObject":
            var Object = asset_get_index(arg0[1]);
            
            with (Object)
            {
                if (variable_instance_exists(Object, arg0[2]))
                {
                    if (arg0[3][0])
                        variable_instance_set(Object, arg0[2], asset_get_index(arg0[3][1]));
                    else
                        variable_instance_set(Object, arg0[2], arg0[3][1]);
                }
            }
            
            break;
        
        case "removeObject":
            instance_destroy(asset_get_index(arg0[1]));
            break;
        
        case "setObjectDepth":
            with (asset_get_index(arg0[1]))
                depth -= real(arg0[2]);
            
            break;
        
        case "addActor":
            with (instance_create_depth(800, 0, 50, oTalksprite))
            {
                Image = arg0[1];
                sprite_index = asset_get_index(arg0[2]);
            }
            
            break;
        
        case "setActor":
            with (oTalksprite)
                Image = arg0[1];
            
            break;
        
        case "switchActor":
            with (oTalksprite)
            {
                switch_chars(arg0[1][0], arg0[1][1]);
                
                if (array_length(arg0) > 2)
                    SecondarySprite = asset_get_index(arg0[2]);
            }
            
            break;
        
        case "removeActor":
            with (oTalksprite)
                Enter = false;
            
            break;
        
        case "fadeOut":
            with (instance_create_depth(x, y, oTextBox.depth + 2, oFadeMachine))
            {
                FadeSeconds = arg0[1];
                Alpha = 0;
                FadeBox = true;
            }
            
            break;
        
        case "fadeIn":
            with (oFadeMachine)
            {
                Alpha = 2;
                FadeSeconds = arg0[1];
                FadeBox = true;
            }
            
            break;
        
        case "playSound":
            if (array_length(arg0) > 4)
                audio_play_sound(asset_get_index(arg0[1]), arg0[2], arg0[3], arg0[4]);
            else
                audio_play_sound(asset_get_index(arg0[1]), arg0[2], arg0[3]);
            
            break;
        
        case "playMusic":
            play_music(asset_get_index(arg0[1]), arg0[2]);
            break;
        
        case "fadeMusic":
            audio_sound_gain(asset_get_index(arg0[1]), arg0[2], arg0[3]);
            break;
        
        case "stopSound":
            audio_stop_sound(asset_get_index(arg0[1]));
            break;
        
        case "night6":
            switch (arg0[1])
            {
                case "vanny":
                    global.Route = UnknownEnum.Value_3;
                    break;
                
                case "michael":
                    global.Route = UnknownEnum.Value_2;
                    break;
            }
            
            with (instance_create_depth(0, 0, 0, oTransitionMinigame))
                Destination = SalvageResults;
            
            break;
        
        case "credits":
            with (instance_create_depth(0, 0, 0, oTransitionMinigame))
                Destination = Credits;
            
            break;
        
        case "failTransition":
            if (global.Night == 5 && has_upgrade(UnknownEnum.Value_41))
            {
                with (oTextBox)
                    money_route_split(has_been_good() && currently_good(), has_been_evil() && currently_evil());
            }
            else if (global.Night == 5 && !currently_good() && !currently_evil())
            {
                audio_stop_all();
                
                with (instance_create_depth(0, 0, 0, oTransitionMinigame))
                    Destination = Credits;
            }
            else
            {
                instance_create_depth(0, 0, 0, oTransitionMinigame);
            }
            
            break;
        
        case "salvage":
            if (global.Night == 5)
                global.Route = UnknownEnum.Value_1;
            
            instance_create_depth(0, 0, 0, oTransitionMinigame);
            break;
        
        case "talbertReveal":
            instance_create_depth(0, 0, depth, oTalbertReveal);
            break;
        
        case "talbertPuppet":
            with (oTalbertReveal)
                PuppetReveal = true;
            
            break;
        
        case "talbert":
            room_goto(TalbertRoom);
            break;
        
        default:
            break;
    }
}

function initialize_mask_sprites()
{
    var MaskSprite = import_sprites("mask.png", sMask, 2, 0, 0, sMask);
    return MaskSprite;
}

function get_guard_themes(arg0, arg1)
{
    var returnThemes = arg0;
    
    for (var i = 0; i < array_length(returnThemes) && i < array_length(arg1); i++)
    {
        var CurrentTheme = get_guard_property(arg1[i], returnThemes[i]);
        
        if (CurrentTheme != returnThemes[i])
        {
            CurrentTheme[0] = import_sound(global.Guard, "/songs/" + CurrentTheme[0]);
            returnThemes[i] = CurrentTheme;
        }
    }
    
    return returnThemes;
}

function and_string(arg0)
{
    if (array_length(arg0) == 0)
        return "";
    
    if (array_length(arg0) == 1)
        return arg0[0];
    
    var String = arg0[0];
    
    for (var i = 1; i < array_length(arg0); i++)
    {
        if (i == (array_length(arg0) - 1))
            String += (" & " + arg0[i]);
        else
            String += (", " + arg0[i]);
    }
    
    return String;
}

function add_description_line(arg0)
{
    show_debug_message(string("STR: {0}", arg0));
    global.GuardParameters.description += "\n- " + arg0;
}

function array_compare(arg0, arg1)
{
    if (array_length(arg0) != array_length(arg1))
        return false;
    
    for (var i = 0; i < array_length(arg0); i++)
    {
        if (!array_contains(arg1, arg0[i]))
            return false;
    }
    
    for (var i = 0; i < array_length(arg1); i++)
    {
        if (!array_contains(arg0, arg1[i]))
            return false;
    }
    
    return true;
}

function set_guard_parameters(arg0 = global.Guard)
{
    var returnVal = {};
    var backup = 
    {
        lives_amount: 3,
        animatronics: [UnknownEnum.Value_16],
        unkillable_animatronics: [],
        unblockable_animatronics: [],
        disabled_animatronics: [],
        upgrades: [],
        minigames: [UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_8],
        consumables: [],
        start_night_item: [],
        extra_money: 0,
        perma_challenge: -1,
        perma_death: false,
        perma_unblockable: false,
        perma_darkness: false,
        perma_obscured:	false,
		perma_retro: false,	
		perma_upsidedown: false,
        perma_flooded: false,
        perma_debt: false,
        perma_half_games: false,
		perma_prize: false,
		perma_random: false,
		perma_d_upgrade: false,
		perma_scoretarget: false,
		perma_revive: false,
		perma_phony: false,
        debt_amount: 15,
        boosted_animatronics: [],
        boosted_shops: [],
        disabled_shops: [],
        natural_regimen: -1,
        upgrades_purchasable: true,
        blacklist_upgrades: [],
        cartridges_purchasable: true,
        blacklist_cartridges: [],
        consumables_purchasable: true,
        blacklist_consumables: [],
        blacklist_endo: [],
        disabled_endo: false,
        starting_power: 100,
        starting_tokens: 0,
        starting_hour: 3,
        starting_temperature: 0,
        inventory_size: 5,
        minigame_token_multiplier: 1,
        blocked_token_multiplier: 1,
        minigame_power_gain: (arg0 == UnknownEnum.Value_178) ? 0.25 : 0,
        disabled_tools: [],
        energy_usage_tools: [],
        power_bonus_multiplier: 1,
        token_bonus_multiplier: 1,
        salvage_bonus_multiplier: 1,
        shop_discount: 1,
        power_rate: 1,
        temperature_rate: 1,
        no_temperature: false,
        no_power: false,
        time_rate: 1,
        aggro_multiplier: 1,
        ai_limit: 20,
        starting_quota_increase: 0,
        nightly_quota_increase: 0,
        point_goal_base: (arg0 == UnknownEnum.Value_8) ? 35 : 50,
        point_goal_nightly: (arg0 == UnknownEnum.Value_8) ? 5 : 0,
        panic_immune_limit: (arg0 == UnknownEnum.Value_29) ? 30 : 40,
        randomize_minigames: (arg0 == UnknownEnum.Value_19) ? true : false,
        string_mechanic: false,
        panic_animatronic: false,
        temperature_tools: [],
        cassie_mechanic: false,
        energy_tools: [],
        mary_mechanic: false,
        eliz_mechanic: false,
        obscure_cameras: false,
        free_mendo: false,
        exponen_mendo: false,
        mimic_ball_price: 0,
        prize_price: 5,
        rewind_price: 5,
        battery_price: 10,
        snowcone_price: 10,
        g_cupcake_price: 15,
        ar_mask_price: 15,
        laserdoor_price: 20,
        beartrap_price: 25,
        deathcoin_price: 30,
        distortion_price: 35,
        pickles_price: 300,
        unlimited_mendo: false,
        prize_amount: 5,
        rewind_amount: 2,
        battery_amount: 3,
        snowcone_amount: 2,
        g_cupcake_amount: 2,
        ar_mask_amount: 2,
        laserdoor_amount: 2,
        beartrap_amount: 1,
        deathcoin_amount: 1,
        distortion_amount: 2,
        pickles_amount: 1,
        show_parameters: true,
        description: get_guard_true_description(arg0)
    };
    returnVal = json_parse(json_stringify(backup));
    
    if (arg0 < 21 || is_numeric(global.Night))
    {
        global.GuardParameters = backup;
        exit;
    }
    
    var struct = get_guard_property("fld_parameters", returnVal, arg0);
    var names = struct_get_names(returnVal);
    
    for (var i = 0; i < array_length(names); i++)
    {
        var name = names[i];
        
        if (variable_struct_exists(struct, name))
            struct_set(returnVal, name, struct_get(struct, name));
    }
    
    global.GuardParameters = returnVal;

    if (returnVal.show_parameters)
    {

        if (returnVal.lives_amount != backup.lives_amount)
            add_description_line(string("You have {0} Lives.", returnVal.lives_amount));

        if (returnVal.perma_death != backup.perma_death)
            add_description_line("Any jumpscare will immediately end your run.");

        if (returnVal.perma_unblockable != backup.perma_unblockable)
            add_description_line("Any jumpscare cannot be blocked.");
        
        if (!array_compare(returnVal.animatronics, backup.animatronics))
        {
            var list = struct.animatronics;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, global.Descriptions[list[i]][0]);
            
            add_description_line(string("Start with {0}.", (array_length(names) > 0) ? and_string(names) : "no animatronics"));
        }
        
        if (array_length(returnVal.unkillable_animatronics) > 0)
        {
            var list = struct.unkillable_animatronics;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, global.Descriptions[list[i]][0]);
            
            add_description_line(string("{0} cannot be removed by any means.", and_string(names)));
        }

        if (array_length(returnVal.unblockable_animatronics) > 0)
        {
            var list = struct.unblockable_animatronics;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, global.Descriptions[list[i]][0]);
            
            add_description_line(string("{0} cannot be blocked by any means.", and_string(names)));
        }

        if (array_length(returnVal.disabled_animatronics) > 0)
        {
            var list = struct.disabled_animatronics;
            names = [];

            for (var i = 0; i < array_length(list); i++)
                array_push(names, global.Descriptions[list[i]][0]);

            add_description_line(string("{0} cannot appear.", and_string(names)));
        }

        if (array_length(returnVal.upgrades) > 0)
        {
            var list = struct.upgrades;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, get_upgrades(list[i]).Name);
            
            add_description_line(string("Start with {0}.", and_string(names)));
        }
        
        if (!array_compare(returnVal.minigames, backup.minigames))
        {
            var list = struct.minigames;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, get_minigame_data(list[i]).Name);
            
            add_description_line(string("Start with {0}.", (array_length(names) > 0) ? and_string(names) : "no minigames"));
        }
        
        if (!array_compare(returnVal.consumables, backup.consumables))
        {
            var list = struct.consumables;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, get_consumables(list[i]).Name);
            
            add_description_line(string("Start with an {0}.", and_string(names)));
        }

        if (!array_compare(returnVal.start_night_item, backup.start_night_item))
        {
            var list = struct.start_night_item;
            names = [];
            items_on_endo_desc = ["Distortion Clock", "Deathcoin", "Snowcone", "Golden Cupcake", "Beartrap", "Laser Doors", "King's Prize", "AR Mask", "Rewind Clock", "Fredbear's Hearts"]
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, items_on_endo_desc[list[i]]);
            
            add_description_line(string("You start each night with the following items: {0}.", and_string(names)));
        }
        
        if (returnVal.perma_challenge != backup.perma_challenge)
            add_description_line(get_eleanor_challenges(returnVal.perma_challenge, 10).Desc);

        if (returnVal.perma_darkness != backup.perma_darkness)
            add_description_line("The entire run will be in complete darkness.");
        
        if (returnVal.perma_obscured != backup.perma_obscured)
            add_description_line("The identities of animatronics will be obscured when making selections.");

        if (returnVal.perma_retro != backup.perma_retro)
            add_description_line("Things will get a little retro. forever.");

        if (returnVal.perma_upsidedown != backup.perma_upsidedown)
            add_description_line("The screen will be upside-down for the entire run");

        if (returnVal.perma_flooded != backup.perma_flooded)
            add_description_line("The office will be underwater for the entire run");

        if (returnVal.perma_debt != backup.perma_debt)
            add_description_line("You will start the every round in token debt. Pay it off before 6 AM.");

        if (returnVal.perma_half_games != backup.perma_half_games)
            add_description_line("Half of your minigames are disabled for the entire run.");

        if (returnVal.perma_prize != backup.perma_prize)
            add_description_line("Prize King activates every so often for the entire run.");

        if (returnVal.perma_random != backup.perma_random)
            add_description_line("A random animatronic is added every night.");

        if (returnVal.perma_d_upgrade != backup.perma_d_upgrade)
            add_description_line("Upgrades are disabled for the entire run.");

        if (returnVal.perma_scoretarget != backup.perma_scoretarget)
            add_description_line("Beat Eleanor's high score every night.");

        if (returnVal.perma_revive != backup.perma_revive)
            add_description_line("Revive removed Animatronics every night.");

        if (returnVal.perma_phony != backup.perma_phony)
            add_description_line("Phony Boss is active for the entire run.");

        if (returnVal.debt_amount != backup.debt_amount)
            add_description_line(string("Felix's token debt is around -{0} tokens.", returnVal.debt_amount));
    
        if (returnVal.disabled_endo != backup.disabled_endo)
            add_description_line("Mendo's shop is disabled");
        
        if (returnVal.extra_money != backup.extra_money)
            add_description_line("Start with an extra $" + string_format(returnVal.extra_money, 1, 2) + ".");
        
        if (array_length(returnVal.boosted_animatronics) > 0)
            add_description_line("Certain animatronics appear more frequently.");
        
        if (array_length(returnVal.boosted_shops) > 0)
        {
            var list = struct.boosted_shops;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, global.Descriptions[shop_to_shopkeeper(list[i])][0]);
            
            add_description_line(string("{0}'s shop{1} will always appear whenever possible.", and_string(names), (array_length(list) > 1) ? "s" : ""));
        }
        
        if (array_length(returnVal.disabled_shops) > 0)
        {
            var list = struct.disabled_shops;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, global.Descriptions[shop_to_shopkeeper(list[i])][0]);
            
            add_description_line(string("{0}'s shop{1} will be unavailable.", and_string(names), (array_length(list) > 1) ? "s" : ""));
        }
        
        if (returnVal.natural_regimen > -1)
            add_description_line(get_regimen(returnVal.natural_regimen).Desc);
        
        if (!returnVal.upgrades_purchasable)
            add_description_line("You cannot obtain any additional upgrades.");
        
        if (!array_compare(returnVal.blacklist_upgrades, backup.blacklist_upgrades))
        {
            var list = struct.blacklist_upgrades;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, get_upgrades(list[i]).Name);
            
            add_description_line(string("You can't buy from Rockstar Freddy's shop: {0}.", and_string(names)));
        }
        
        if (!returnVal.cartridges_purchasable)
            add_description_line("You cannot obtain any additional minigame cartridges.");

        if (!array_compare(returnVal.blacklist_cartridges, backup.blacklist_cartridges))
        {
            var list = struct.blacklist_cartridges;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, get_minigame_data(list[i]).Name);
            
            add_description_line(string("You can't buy from Rockstar Bonnie's shop: {0}.", and_string(names)));
        }
        
        if (!returnVal.consumables_purchasable)
            add_description_line("You cannot obtain any additional consumables.");

        if (!array_compare(returnVal.blacklist_consumables, backup.blacklist_consumables))
        {
            var list = struct.blacklist_consumables;
            names = [];
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, get_consumables(list[i]).Name);
            
            add_description_line(string("You can't buy from Rockstar Chica's shop: {0}.", and_string(names)));
        }

        if (!array_compare(returnVal.blacklist_endo, backup.blacklist_endo))
        {
            var list = struct.blacklist_endo;
            names = [];
            items_on_endo_desc = ["Battery Pack", "Distortion Clock", "Deathcoin", "Snowcone", "Golden Cupcake", "Beartrap", "Laser Doors", "King's Prize", "Mimic Ball", "AR Mask", "Rewind Clock"]
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, items_on_endo_desc[list[i]]);
            
            add_description_line(string("You can't buy from Mendo's shop: {0}.", and_string(names)));
        }

        if (returnVal.free_mendo != backup.free_mendo)
            add_description_line("Items from Mendo's shop are free.");

        if (returnVal.mimic_ball_price != backup.mimic_ball_price && returnVal.mimic_ball_price >= 0)
            add_description_line(string("Mimic Ball base price change to {0} Tokens.", returnVal.mimic_ball_price));

        if (returnVal.prize_price != backup.prize_price && returnVal.prize_price >= 0)
            add_description_line(string("King's Prize base price change to {0} Tokens.", returnVal.prize_price));

        if (returnVal.rewind_price != backup.rewind_price && returnVal.rewind_price >= 0)
            add_description_line(string("Rewind Clock base price change to {0} Tokens.", returnVal.rewind_price));

        if (returnVal.battery_price != backup.battery_price && returnVal.battery_price >= 0)
            add_description_line(string("Battery Pack base price change to {0} Tokens.", returnVal.battery_price));

        if (returnVal.snowcone_price != backup.snowcone_price && returnVal.snowcone_price >= 0)
            add_description_line(string("Snowcone base price change to {0} Tokens.", returnVal.snowcone_price));

        if (returnVal.g_cupcake_price != backup.g_cupcake_price && returnVal.g_cupcake_price >= 0)
            add_description_line(string("Golden Cupcake base price change to {0} Tokens.", returnVal.g_cupcake_price));

        if (returnVal.ar_mask_price != backup.ar_mask_price && returnVal.ar_mask_price >= 0)
            add_description_line(string("AR Mask base price change to {0} Tokens.", returnVal.ar_mask_price));

        if (returnVal.laserdoor_price != backup.laserdoor_price && returnVal.laserdoor_price >= 0)
            add_description_line(string("Laser Doors base price change to {0} Tokens.", returnVal.laserdoor_price));

        if (returnVal.beartrap_price != backup.beartrap_price && returnVal.beartrap_price >= 0)
            add_description_line(string("Beartrap base price change to {0} Tokens.", returnVal.beartrap_price));

        if (returnVal.deathcoin_price != backup.deathcoin_price && returnVal.deathcoin_price >= 0)
            add_description_line(string("Death Coin base price change to {0} Tokens.", returnVal.deathcoin_price));

        if (returnVal.distortion_price != backup.distortion_price && returnVal.distortion_price >= 0)
            add_description_line(string("Distortion Clock base price change to {0} Tokens.", returnVal.distortion_price));
        
        if (returnVal.pickles_price > 300)
            add_description_line(string("Pickles base price change to {0} Tokens.", returnVal.pickles_price));
        else if (returnVal.pickles_price < 300)
            add_description_line("Nice Try");

        if (returnVal.exponen_mendo != backup.exponen_mendo)
            add_description_line("Items from Mendo's shop get exponentially more expensive for each one purchased.");

        if (returnVal.unlimited_mendo != backup.unlimited_mendo)
            add_description_line("Items from Mendo's shop are in unlimited supply.");

        if (returnVal.prize_amount != backup.prize_amount && returnVal.prize_amount > 0)
            add_description_line(string("You start with {0} King's Prize(s) per night.", returnVal.prize_amount));

        if (returnVal.rewind_amount != backup.rewind_amount && returnVal.rewind_amount > 0)
            add_description_line(string("You start with {0} Rewind Clock(s) per night.", returnVal.rewind_amount));

        if (returnVal.battery_amount != backup.battery_amount && returnVal.battery_amount > 0)
            add_description_line(string("You start with {0} Battery Pack(s) per night.", returnVal.battery_amount));

        if (returnVal.snowcone_amount != backup.snowcone_amount && returnVal.snowcone_amount > 0)
            add_description_line(string("You start with {0} Snowcone(s) per night.", returnVal.snowcone_amount));

        if (returnVal.g_cupcake_amount != backup.g_cupcake_amount && returnVal.g_cupcake_amount > 0)
            add_description_line(string("You start with {0} Golden Cupcake(s) per night.", returnVal.g_cupcake_amount));

        if (returnVal.ar_mask_amount != backup.ar_mask_amount && returnVal.ar_mask_amount > 0)
            add_description_line(string("You start with {0} AR Mask(s) per night.", returnVal.ar_mask_amount));

        if (returnVal.laserdoor_amount != backup.laserdoor_amount && returnVal.laserdoor_amount > 0)
            add_description_line(string("You start with {0} Laser Doors per night.", returnVal.laserdoor_amount));

        if (returnVal.beartrap_amount != backup.beartrap_amount && returnVal.beartrap_amount > 0)
            add_description_line(string("You start with {0} Beartrap(s) per night.", returnVal.beartrap_amount));

        if (returnVal.deathcoin_amount != backup.deathcoin_amount && returnVal.deathcoin_amount > 0)
            add_description_line(string("You start with {0} Death Coin(s) per night.", returnVal.deathcoin_amount));

        if (returnVal.distortion_amount != backup.distortion_amount && returnVal.distortion_amount > 0)
            add_description_line(string("You start with {0} Distortion Clock(s) per night.", returnVal.distortion_amount));
        
        if (returnVal.pickles_amount > 1)
            add_description_line(string("You start with {0} Pickles per night.", returnVal.pickles_amount));
        
        if (returnVal.starting_power != backup.starting_power)
            add_description_line(string("You start each night with {0}% power.", returnVal.starting_power));
        
        if (returnVal.starting_tokens != backup.starting_tokens)
            add_description_line(string("You start each night with {0} tokens.", returnVal.starting_tokens));

        if (returnVal.starting_temperature != backup.starting_temperature)
            add_description_line(string("Start each night at {0} temperature.", returnVal.starting_temperature));
        
        if (returnVal.inventory_size != backup.inventory_size)
            add_description_line(string("Your inventory can hold {0} items at once.", returnVal.inventory_size));
        
        if (returnVal.minigame_token_multiplier != backup.minigame_token_multiplier)
            add_description_line(string("Token earnings from minigames are multiplied by {0}x.", returnVal.minigame_token_multiplier));
        
        if (returnVal.blocked_token_multiplier != backup.blocked_token_multiplier)
            add_description_line(string("Token earnings from blocked animatronics are multiplied by {0}x.", returnVal.blocked_token_multiplier));
        
        if (returnVal.minigame_power_gain != backup.minigame_power_gain)
            add_description_line(string("You restore {0}% power for every token earned from playing minigames.", returnVal.minigame_power_gain));

        if (!array_compare(returnVal.disabled_tools, backup.disabled_tools))
        {
            var list = struct.disabled_tools;
            names = [];
            tools = ["Fan", "Flashlight", "Left Door", "Right Door", "Doors", "Monitor", "Mask", "Blinds"]
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, tools[list[i]]);

            add_description_line(string("Disabled tools: {0}", and_string(names)));
        }
        
        if (!array_compare(returnVal.energy_usage_tools, backup.energy_usage_tools))
        {
            var list = struct.energy_usage_tools;
            names = [];
            tools = ["Fan", "Flashlight", "Left Door", "Right Door", "Doors", "Monitor"]
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, tools[list[i]]);

            add_description_line(string("These tools don't use energy: {0}", and_string(names)));
        }

        if (returnVal.starting_hour != backup.starting_hour)
        {
            if (returnVal.starting_hour <= 1)
                add_description_line("You start each round at 12 AM.");
            else if (returnVal.starting_hour == 2)
                add_description_line("You start each round at 3 AM.");
            else if (returnVal.starting_hour >= 4)
                add_description_line("You start each round at 4:30 AM.");
        }
        
        if (returnVal.salvage_bonus_multiplier != backup.salvage_bonus_multiplier)
            add_description_line(string("Animatronics' salvage values are multiplied by {0}x.", returnVal.salvage_bonus_multiplier));
        
        if (returnVal.token_bonus_multiplier != backup.token_bonus_multiplier)
            add_description_line(string("Token bonuses are multiplied by {0}x.", returnVal.token_bonus_multiplier));
        
        if (returnVal.power_bonus_multiplier != backup.power_bonus_multiplier)
            add_description_line(string("Power bonuses are multiplied by {0}x.", returnVal.power_bonus_multiplier));
        
        if (returnVal.shop_discount != backup.shop_discount)
            add_description_line(string("Shop prices are multiplied by {0}x.", returnVal.shop_discount));
        
        if (returnVal.power_rate != backup.power_rate)
            add_description_line(string("Your power drains {0}x as fast.", returnVal.power_rate));
        
        if (returnVal.temperature_rate != backup.temperature_rate)
            add_description_line(string("Your temperature rises {0}x as fast.", returnVal.temperature_rate));

        if (returnVal.no_temperature != backup.no_temperature)
            add_description_line("Temperature is freezed for the entire run");

        if (returnVal.no_power != backup.no_power)
            add_description_line("Unlimited power for the entire run");

        if (returnVal.time_rate != backup.time_rate)
        {
            if (returnVal.time_rate > 1)
                add_description_line(string("Time progresses at {0}x speed.", round(returnVal.time_rate)));
            else
                add_description_line(string("Time progresses at {0}x speed.", returnVal.time_rate));
        }

        if (returnVal.aggro_multiplier != backup.aggro_multiplier)
            add_description_line(string("Animatronics will be {0}x as aggressive.", returnVal.aggro_multiplier));

        if (returnVal.ai_limit != backup.ai_limit)
            add_description_line(string("Animatronics have a AI limit of {0}.", clamp(returnVal.ai_limit, 1, 35)));
        
        if (returnVal.starting_quota_increase != 0)
            add_description_line(string("Your initial animatronic quota is increased by {0}.", returnVal.starting_quota_increase));
        
        if (returnVal.nightly_quota_increase != 0)
            add_description_line(string("Your nightly animatronic quota is increased by {0}.", returnVal.nightly_quota_increase));
        
        if (returnVal.randomize_minigames != backup.randomize_minigames)
            add_description_line("Your minigames are randomized.");
        
        if (!global.GuardParameters.upgrades_purchasable)
            array_push(global.GuardParameters.disabled_shops, UnknownEnum.Value_0);
        
        if (!global.GuardParameters.cartridges_purchasable)
            array_push(global.GuardParameters.disabled_shops, UnknownEnum.Value_1, UnknownEnum.Value_7);
        
        if (!global.GuardParameters.consumables_purchasable)
            array_push(global.GuardParameters.disabled_shops, UnknownEnum.Value_2);

        if (returnVal.string_mechanic != backup.string_mechanic)
            add_description_line("Has String's Mechanics.");

        if (returnVal.cassie_mechanic != backup.cassie_mechanic)
            add_description_line("Has Cassie's Mechanics.");

        if (returnVal.mary_mechanic != backup.mary_mechanic)
            add_description_line("Has Mary's Mechanics.");

        if (returnVal.eliz_mechanic != backup.eliz_mechanic)
            add_description_line("Has Elizabeth Afton's Mechanics.");

        if (returnVal.obscure_cameras != backup.obscure_cameras)
            add_description_line("Your cameras are obscured.");

        if (returnVal.panic_animatronic != backup.panic_animatronic)
            add_description_line("Dealing with animatronics increases your temperature.");

        if (!array_compare(returnVal.temperature_tools, backup.temperature_tools))
        {
            var list = struct.temperature_tools;
            names = [];
            tools = ["why", "Flashlight", "Open Left Door", "Open Right Door", "Open Doors", "Monitor", "Mask", "Blinds"]
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, tools[list[i]]);

            add_description_line(string("These tools will lower the temperature: {0}", and_string(names)));
        }

        if (!array_compare(returnVal.energy_tools, backup.energy_tools))
        {
            var list = struct.energy_tools;
            names = [];
            tools = ["Fan", "Flashlight", "Open Left Door", "Open Right Door", "Open Doors", "Monitor", "Mask", "Blinds"]
            
            for (var i = 0; i < array_length(list); i++)
                array_push(names, tools[list[i]]);

            add_description_line(string("These tools will recover your energy like Cassie's Ability: {0}", and_string(names)));
        }
    }
}

function set_guard_parameter_description(arg0)
{
    var params = global.GuardParameters;
    
    if (true_guard_ability(arg0) == UnknownEnum.Value_1)
    {
    }
}

function get_guard_music_player(arg0, arg1)
{
    var Themes = [];
    
    for (var i = 0; i < array_length(arg0); i++)
    {
        var Data = arg0[i];
        var CanLoop = array_length(Data) == 6;
        var Song = 
        {
            Name: Data[0],
            File: import_sound(arg1, string("/songs/{0}", Data[1]), CanLoop ? Data[5] : -4),
            Unlocked: true,
            Loop: CanLoop,
            BPM: Data[2],
            OrgName: Data[3],
            OrgGame: Data[4]
        };
        array_push(Themes, Song);
    }
    
    return Themes;
}

function read_script(arg0, arg1 = {})
{
    for (var i = 0; i < array_length(arg0); i++)
        handle_line(arg0[i], arg1);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_7 = 7,
    Value_8,
    Value_16 = 16,
    Value_19 = 19,
    Value_29 = 29,
    Value_30 = 30,
    Value_41 = 41,
    Value_178 = 178
}
