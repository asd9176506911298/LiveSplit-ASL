state("CasualtiesUnknown") { }

startup
{
    Assembly.Load(File.ReadAllBytes("Components/asl-help")).CreateInstance("Unity");
    vars.Helper.LoadSceneManager = true;
}

init
{
    vars.Helper.TryLoad = (Func<dynamic, bool>)(mono =>
    {
        vars.Helper["chapter"] = mono.Make<int>("WorldGeneration", "world", "biomeDepth");

        return true;
    });
}


update
{
    current.ActiveScene = vars.Helper.Scenes.Active.Name ?? old.ActiveScene;
    // current.LoadingScene = vars.Helper.Scenes.Loaded[0].Name ?? current.loadingScene;


    if (old.ActiveScene != current.ActiveScene)
        vars.Log("ActiveScene: " + old.ActiveScene + " -> " + current.ActiveScene);
    // if (old.LoadingScene != current.LoadingScene)
    //     vars.Log("LoadingScene: " + old.LoadingScene + " -> " + current.LoadingScene);

    if (old.chapter != current.chapter)
        vars.Log("chapter: " + old.chapter + " -> " + current.chapter);
}

start
{
    if (old.ActiveScene != current.ActiveScene && current.ActiveScene == "SampleScene")
    {
        vars.Log("Start");
        return true;
    }
}

split
{
    if (old.chapter != current.chapter)
    {
        vars.Log("chapter change Split");
        return true;
    }
}

reset
{
    if (old.ActiveScene != current.ActiveScene && current.ActiveScene == "PreGen")
    {
        vars.Log("reset");
        return true;
    }
}

//SampleScene -> PreGen
