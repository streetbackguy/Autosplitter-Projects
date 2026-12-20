state("LiveSplit")
{}

startup
{
    Assembly.Load(File.ReadAllBytes("Components/emu-help-v3")).CreateInstance("GBC");

    vars.WinFlag = vars.Helper.Make<byte>(0xC08C);
    vars.Scene = vars.Helper.Make<byte>(0xC082);
    vars.SubScene = vars.Helper.Make<byte>(0xC083);
    vars.Screen = vars.Helper.Make<byte>(0xC000);
    vars.Transition = vars.Helper.Make<byte>(0xC054);

    vars.Splits = new HashSet<string>();

    settings.Add("GRINCH", true, "The Grinch (GBC) Splits");
        settings.Add("S1", true, "Scene 1", "GRINCH");
            settings.Add("12", true, "Scene 1-1", "S1");
            settings.Add("13", true, "Scene 1-2", "S1");
            settings.Add("14", true, "Scene 1-3", "S1");
            settings.Add("15", true, "Scene 1-4", "S1");
            settings.Add("21", true, "Scene 1-5", "S1");
        settings.Add("S2", true, "Scene 2", "GRINCH");
            settings.Add("22", true, "Scene 2-1", "S2");
            settings.Add("23", true, "Scene 2-2", "S2");
            settings.Add("24", true, "Scene 2-3", "S2");
            settings.Add("25", true, "Scene 2-4", "S2");
            settings.Add("31", true, "Scene 2-5", "S2");
        settings.Add("S3", true, "Scene 3", "GRINCH");
            settings.Add("32", true, "Scene 3-1", "S3");
            settings.Add("33", true, "Scene 3-2", "S3");
            settings.Add("34", true, "Scene 3-3", "S3");
            settings.Add("35", true, "Scene 3-4", "S3");
            settings.Add("41", true, "Scene 3-5", "S3");
        settings.Add("S4", true, "Scene 4", "GRINCH");
            settings.Add("42", true, "Scene 4-1", "S4");
            settings.Add("43", true, "Scene 4-2", "S4");
            settings.Add("44", true, "Scene 4-3", "S4");
            settings.Add("45", true, "Scene 4-4", "S4");
            settings.Add("51", true, "Scene 4-5", "S4");
        settings.Add("S5", true, "Scene 5", "GRINCH");
            settings.Add("52", true, "Scene 5-1", "S5");
            settings.Add("53", true, "Scene 5-2", "S5");
            settings.Add("54", true, "Scene 5-3", "S5");
            settings.Add("55", true, "Scene 5-4", "S5");
            settings.Add("61", true, "Scene 5-5", "S5");
        settings.Add("S6", true, "Scene 6", "GRINCH");
            settings.Add("62", true, "Scene 6-1", "S6");
            settings.Add("63", true, "Scene 6-2", "S6");
            settings.Add("64", true, "Scene 6-3", "S6");
            settings.Add("65", true, "Scene 6-4", "S6");
            settings.Add("71", true, "Scene 6-5", "S6");
        settings.Add("S7", true, "Scene 7", "GRINCH");
            settings.Add("72", true, "Scene 7-1", "S7");
            settings.Add("73", true, "Scene 7-2", "S7");
            settings.Add("74", true, "Scene 7-3", "S7");
            settings.Add("75", true, "Scene 7-4", "S7");
            settings.Add("76", true, "Scene 7-5", "S7");
            settings.Add("77", true, "Scene 7-6", "S7");
            settings.Add("78", true, "Scene 7-7", "S7");
            settings.Add("79", true, "Scene 7-8", "S7");
            settings.Add("710", true, "Scene 7-9", "S7");
            settings.Add("8", true, "Scene 7-10", "S7");
}

update
{
    if(vars.WinFlag.Old == 3 && vars.WinFlag.Current == 0 && vars.SubScene.Current != vars.SubScene.Old)
    {
        print("Split: " + vars.Scene.Current.ToString() + " - " + vars.SubScene.Current.ToString());
    }
}

start
{
    return vars.Screen.Current == 13 && vars.Screen.Old < 13;
}

isLoading
{
    return vars.Transition.Current == 0;
}

split
{
    if(vars.WinFlag.Current == 3 && vars.WinFlag.Current == 0 && vars.SubScene.Current != vars.SubScene.Old)
    {
        return settings[vars.Scene.Current.ToString() + vars.SubScene.Current.ToString()] && vars.Splits.Add(vars.Scene.Current.ToString() + vars.SubScene.Current.ToString());
    }

    if(vars.Scene.Current == 8 && vars.WinFlag.Old == 3 && vars.WinFlag.Current == 0)
    {
        return settings[vars.Scene.Current.ToString()] && vars.Splits.Add(vars.Scene.Current.ToString());
    }
}

onStart
{
    vars.Splits.Clear();
}