state("DragonQuestMonsters4-Win64-Shipping") { }

startup
{
	Assembly.Load(File.ReadAllBytes("Components/uhara10")).CreateInstance("Main");
	vars.Uhara.EnableDebug(); 
	vars.Uhara.AlertLoadless();
}

init
{
	vars.Events = vars.Uhara.CreateTool("UnrealEngine", "Events");
    vars.Utils = vars.Uhara.CreateTool("UnrealEngine", "Utils");
	
	// GWorld.FName
	vars.Resolver.Watch<uint>("GWorldName", vars.Utils.GWorld, 0x18);
    vars.Resolver.Watch<bool>("GSync", vars.Utils.GSync);

    // GEngine.GWorld.PersistentLevel.LevelScriptActor._resident_ui._fade_actor._fade._widget.W_Fade_C
	vars.Resolver.Watch<uint>("LoadingScreen", vars.Utils.GWorld, 0x30, 0xF0, 0x2E0, 0x2A8, 0x2B0, 0xE0, 0xDC);

    // GEngine.GameInstance.LocalPlayer[0].PlayerController.AcknowledgedPawn._jorro_action._circle_component
	vars.Resolver.Watch<uint>("RootSplashScreen", vars.Utils.GEngine, 0x1248, 0x38, 0x0, 0x30, 0x350, 0x7D0, 0xA0);

    current.World = "";
}

update
{
	vars.Uhara.Update();

    var world = vars.Utils.FNameToString(current.GWorldName);
	if (!string.IsNullOrEmpty(world) && world != "None")
		current.World = world;
	
	if (old.World != current.World)
		vars.Uhara.Log("GWorldName: " + current.World.ToString());

    if (old.LoadingScreen != current.LoadingScreen)
		vars.Uhara.Log("LoadingScreen: " + current.LoadingScreen.ToString());
}

isLoading
{
	return current.LoadingScreen == 0 && current.RootSplashScreen == 0 || current.GSync;
}

exit
{
	timer.IsGameTimePaused = true;
}
