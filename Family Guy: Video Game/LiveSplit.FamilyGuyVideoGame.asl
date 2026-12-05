state("Livesplit")
{
}

startup
{
    Assembly.Load(File.ReadAllBytes("Components/emu-help-v3")).CreateInstance("PS2");
    vars.Log = (Action<object>)(output => print("[Family Guy: Video Game!] " + output));

    vars.MapNameStart = vars.Helper.MakeString(5, 0x1C006B8);
    vars.MainMenuState = vars.Helper.MakeString(1, 0x1C006D8);
    vars.PeterAnimation = vars.Helper.Make<byte>(0x2C82D5);
    vars.MapName = vars.Helper.MakeString(5, 0x35E838);
    vars.MapType = vars.Helper.Make<short>(0x272FC4);
    vars.GameState = vars.Helper.Make<byte>(0x273DB5);
    vars.ChickenBattle = vars.Helper.Make<byte>(0x2472A3);

    settings.Add("FGVG", true, "Family Guy Video Game (PS2) Splits");
        settings.Add("1011_01", true, "Griffin House", "FGVG");
        settings.Add("1112_01", true, "Quahog Hospital MRI", "FGVG");
        settings.Add("1211_08", true, "Quahog Police Station Jail", "FGVG");
        settings.Add("1114_01", true, "Quahog Hospital Liposuction", "FGVG");
        settings.Add("1412_05", true, "Streets of Quahog", "FGVG");
        settings.Add("1215_01", true, "Quahog Police Station Evidence Locker", "FGVG");
        settings.Add("1514_04", true, "Peter's Brain", "FGVG");
        settings.Add("1421_01", true, "Spooner Street", "FGVG");
        settings.Add("2122_01", true, "Quahog Channel 5 Newsroom", "FGVG"); 
	settings.Add("2222_03", true, "Cheesie Charlie's Good", "FGVG");       
	settings.Add("2215_08", true, "Cheesie Charlie's Evil", "FGVG");
        settings.Add("1521_05", true, "Peter's Testicles", "FGVG");
        settings.Add("2130_01", true, "Quahog Channel 5 Make-up Rooms", "FGVG");
        settings.Add("3031_01", true, "Geronimo's Palace Wedding Chapel", "FGVG");
        settings.Add("3130_05", true, "Bertram's Lair Nursery", "FGVG");
        settings.Add("3040_01", true, "Geronimo's Palace Wrestling Ring", "FGVG");
        settings.Add("4031_08", true, "Quahog Racetrack Lounge", "FGVG");
        settings.Add("3132_01", true, "Bertram's Lair Rescuing Rupert", "FGVG");
        settings.Add("3240_08", true, "Quahog Harbor", "FGVG");
        settings.Add("4032_04", true, "Quahog Racetrack Stands", "FGVG");
        settings.Add("3243_01", true, "Quahog Beach", "FGVG");
        settings.Add("4344_01", true, "Playground", "FGVG");
        settings.Add("44_01", true, "Chicken Fight", "FGVG");

    vars.Splits = new HashSet<string>();
}

update
{
    if(vars.MapName.Current != vars.MapName.Old)
    {
        vars.Log("MapName: " + vars.MapName.Current.ToString());
    }

    if(vars.MapNameStart.Current != vars.MapNameStart.Old)
    {
        vars.Log("MapNameStart: " + vars.MapNameStart.Current.ToString());
    }

    if(vars.MapType.Current != vars.MapType.Old)
    {
        vars.Log("MapType: " + vars.MapType.Current.ToString());
    }
}

split
{
    if(vars.MapName.Current != vars.MapName.Old && vars.GameState.Current == 1 && !vars.Splits.Contains(vars.MapName.Old.ToString().Substring(0, Math.Min(2, vars.MapName.Old.ToString().Length)) + vars.MapName.Current.ToString()))
    {
        return settings[vars.MapName.Old.ToString().Substring(0, Math.Min(2, vars.MapName.Old.ToString().Length)) + vars.MapName.Current.ToString()] && vars.Splits.Add(vars.MapName.Old.ToString().Substring(0, Math.Min(2, vars.MapName.Old.ToString().Length)) + vars.MapName.Current.ToString());
    }

	if(vars.PeterAnimation.Current == 241 && vars.PeterAnimation.Old == 13 && vars.MapNameStart.Current == "44_00")
    {
        return settings["44_01"];
    }


}

start
{
    return vars.MainMenuState.Current == "!" && vars.MainMenuState.Old == "#" && vars.MapNameStart.Old == "99_92";
}

onStart
{
    vars.Splits.Clear();
}
