state("LiveSplit")
{}

startup
{
    Assembly.Load(File.ReadAllBytes("Components/emu-help-v3")).CreateInstance("NDS");

    vars.Level = vars.Helper.Make<byte>(0x02198ae0);
    vars.LevelComplete = vars.Helper.Make<byte>(0x0207cd5f);
    vars.FileSelect = vars.Helper.Make<byte>(0x021989a0);
    vars.Loads = vars.Helper.Make<bool>(0x02078c22);

    settings.Add("HTGSC", true, "How The Grinch Stole Christmas Splits");
        settings.Add("Level0", true, "Level 1", "HTGSC");
        settings.Add("Level1", true, "Level 2", "HTGSC");
        settings.Add("Level2", true, "Level 3", "HTGSC");
        settings.Add("Level3", true, "Level 4", "HTGSC");
        settings.Add("Level4", true, "Level 5", "HTGSC");
        settings.Add("Level5", true, "Level 6", "HTGSC");
        settings.Add("Level6", true, "Level 7", "HTGSC");

    vars.Splits = new HashSet<string>();
}

update
{
    if(vars.Level.Current != vars.Level.Old)
    {
        print("Level: " + vars.Level.Current+1);
    }
}

split
{
    if(vars.LevelComplete.Current == 2 && !vars.Splits.Contains("Level"+vars.Level.Current.ToString()))
    {
        return settings["Level"+vars.Level.Current.ToString()] && vars.Splits.Add("Level"+vars.Level.Current.ToString());
    }
}

start
{
    return vars.FileSelect.Old == 255 && vars.FileSelect.Current != 255;
}

isLoading
{
    return vars.Loads.Current;
}

onStart
{
    vars.Splits.Clear();
}

reset
{
    return vars.FileSelect.Current == 255 && vars.FileSelect.Old != 255;
}
