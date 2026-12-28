state("AooniB"){}

startup
{
    Assembly.Load(File.ReadAllBytes("Components/uhara10")).CreateInstance("Main");
    vars.Uhara.EnableDebug();

    // AssetName(mapName) -> 顯示名稱（同時也是設定項清單，順序 = 房間 ID 順序）
    var names = new Dictionary<string, string>
    {
        {"Hotel_Outside", "新館_外観"},
        {"Hotel_ParkingLot-1B", "新館地下_駐車場1B"},
        {"Hotel_ParkingLot-1C", "新館地下_駐車場1C"},
        {"Hotel_ParkingLot-1D", "新館地下_駐車場1D"},
        {"Hotel_ParkingLot-2A", "新館地下_駐車場2A"},
        {"Hotel_ParkingLot-2B", "新館地下_駐車場2B"},
        {"Hotel_ParkingLot-2D", "新館地下_駐車場2D"},
        {"Hotel_FrontWarehouse", "新館地下_資材室前"},
        {"Hotel_PowerOffice", "新館地下_電力室"},
        {"Hotel_GuardRm", "新館地下_警備室"},
        {"Hotel_BFMWC", "新館地下_男子トイレ"},
        {"Hotel_BFFWC", "新館地下_女子トイレ"},
        {"Hotel_Warehouse", "新館地下_資材室"},
        {"Hotel_StairsTo1F", "新館地下_1F行き階段"},
        {"Hotel_BFOffice", "新館地下_事務室"},
        {"Hotel_Entrance", "新館1F_エントランス"},
        {"Hotel_FrontDesk", "新館1F_フロント"},
        {"Hotel_1FLobby", "新館1F_ロビー"},
        {"Hotel_1FRestr", "新館1F_レストラン"},
        {"Hotel_ArtRm", "新館1F_美術コーナー"},
        {"Hotel_GardenEntrance", "新館1F_庭園入口"},
        {"Hotel_StairsToBF", "新館1F_地下行き階段"},
        {"Hotel_1FPassage", "新館1F_廊下"},
        {"Hotel_1FEVHall", "新館1F_EVホール"},
        {"Hotel_1FPassageToOld", "新館1F_旧館通路"},
        {"Hotel_Garden", "新館_庭園"},
        {"Hotel_1FMWC", "新館1F_男子トイレ"},
        {"Hotel_1FFWC", "新館1F_女子トイレ"},
        {"Hotel_FDressingRm", "新館_女子脱衣室"},
        {"Hotel_MDressingRm", "新館_男子脱衣室"},
        {"Hotel_FIndoorBath", "新館_女子内風呂"},
        {"Hotel_MIndoorBath", "新館_男子内風呂"},
        {"Hotel_Open-airBath", "新館_露天風呂"},
        {"Hotel_ArtStorage", "新館1F_美術物置"},
        {"Hotel_1FEVHall_Epilogue", "新館_1FEVホール"},
        {"Hotel_2FLobby", "新館2F_ロビー"},
        {"Hotel_2FRestr", "新館2F_レストラン"},
        {"Hotel_2FEVHall", "新館2F_EVホール"},
        {"Hotel_2FEastPassage", "新館2F_廊下東"},
        {"Hotel_2FSouthPassage", "新館2F_廊下南"},
        {"Hotel_2FPassageToOld", "新館2F_旧館通路"},
        {"Hotel_2FMWC", "新館2F_男子トイレ"},
        {"Hotel_2FFWC", "新館2F_女子トイレ"},
        {"Hotel_2FOffice", "新館2F_事務室"},
        {"Hotel_Banquet-ASUKA", "新館_宴会場飛鳥"},
        {"Hotel_Banquet-FUJI", "新館_宴会場富士"},
        {"Hotel_3FEVHall", "新館3F_EVホール"},
        {"Hotel_Front3FEVHall", "新館3F_EV前廊下"},
        {"Hotel_Rm301", "新館_301号室"},
        {"Hotel_Rm302", "新館_302号室"},
        {"Hotel_Rm303", "新館_303号室"},
        {"Hotel_Rm305", "新館_305号室"},
        {"Hotel_Rm306", "新館_306号室"},
        {"Hotel_Bedroom306", "新館_306号室寝室"},
        {"Hotel_Rm307", "新館_307号室"},
        {"Hotel_Rm308", "新館_308号室"},
        {"Hotel_Rm310", "新館_310号室"},
        {"Hotel_3FLinenRm", "新館3F_リネン室"},
        {"Hotel_3FPassage", "新館3F_廊下"},
        {"Hotel_4FEVHall", "新館4F_EVホール"},
        {"Hotel_Front4FEVHall", "新館4F_EV前廊下"},
        {"Hotel_Rm401", "新館_401号室"},
        {"Hotel_Rm405", "新館_405号室"},
        {"Hotel_Rm406", "新館_406号室"},
        {"Hotel_Bedroom406", "新館_406号室寝室"},
        {"Hotel_Rm407", "新館_407号室"},
        {"Hotel_Rm408", "新館_408号室"},
        {"Hotel_Rm410", "新館_410号室"},
        {"Hotel_4FLinenRm", "新館4F_リネン室"},
        {"Hotel_4FPassage", "新館4F_廊下"},
        {"Old_PassageToHotel", "旧館_新館通路"},
        {"Old_Entrance", "旧館_エントランス"},
        {"Old_Lobby", "旧館_ロビー"},
        {"Old_Restr", "旧館_食堂"},
        {"Old_KaraokeRm", "旧館_カラオケルーム"},
        {"Old_1FPassage", "旧館1F_廊下"},
        {"Old_1FDistantStairs", "旧館1F_離れ階段"},
        {"Old_1FWC", "旧館1F_トイレ"},
        {"Old_HiddenStairs", "旧館_隠し階段"},
        {"Old_FDressingRm", "旧館_女子脱衣室"},
        {"Old_MDressingRm", "旧館_男子脱衣室"},
        {"Old_MOpen-airBath", "旧館_男子露天風呂"},
        {"Old_Entrance_Performance", "旧館_エントランス_演出用"},
        {"Old_2FWestPassage", "旧館2F_廊下西"},
        {"Old_2FEastPassage", "旧館2F_廊下東"},
        {"Old_LinenRm", "旧館_リネン室"},
        {"Old_Rm201", "旧館_201号室"},
        {"Old_Rm202", "旧館_202号室"},
        {"Old_Rm203", "旧館_203号室"},
        {"Old_Rm204", "旧館_204号室"},
        {"Old_Rm205", "旧館_205号室"},
        {"Old_Rm210", "旧館_210号室"},
        {"Old_Rm211", "旧館_211号室"},
        {"Old_Rm212", "旧館_212号室"},
        {"Old_Rm213", "旧館_213号室"},
        {"Old_Rm214", "旧館_214号室"},
        {"Old_BFDistantStairs", "旧館_地下離れ階段"},
        {"Old_BFEastPassage", "旧館_地下廊下"},
        {"Old_BlueLotus", "旧館_青蓮の池"},
        {"Old_HangingScrollRm", "旧館_掛け軸展示室"},
        {"Old_BFExhibitionRm", "旧館_地下展示室"},
        {"Old_TestPool", "旧館_実験プール"},
        {"Old_MedicalRm", "旧館_医療施設"},
        {"Old_HumanFacility", "旧館_人体実験施設"},
        {"Old_Chamber", "旧館_薬剤室"},
        {"Old_BoilerRm", "旧館_ボイラー室"},
        {"Cave_WestPassage", "洞窟_西通路"},
        {"Cave_CenterPassage", "洞窟_中央通路"},
        {"Cave_EastPassage", "洞窟_東通路"},
        {"Cave_NorthPassage", "洞窟_北通路"},
        {"Cave_River", "洞窟_裏川"},
        {"Cave_SecludedHotSpring", "洞窟_秘湯温泉"},
        {"Cave_MysteriousRm", "洞窟_謎の部屋"},
        {"Cave_HiddenRm", "洞窟_隠し部屋"},
        {"Cave_NorthRm", "洞窟_北部屋"},
        {"Cave_WestRm", "洞窟_西部屋"},
        {"Cave_SouthRm", "洞窟_南部屋"},
        {"Cave_SouthEastRm", "洞窟_南東部屋"},
        {"Cave_FrontCell", "洞窟_牢屋前"},
        {"Cave_WestCell", "洞窟_西牢屋"},
        {"Cave_EastCell", "洞窟_東牢屋"},
        {"Cave_BillRm", "洞窟_お札部屋"},
        {"Cave_BlueJizoRm", "洞窟_青地蔵部屋"},
        {"Cave_Entrance", "洞窟_入口"},
        {"Cave_Facility", "洞窟_実験施設"},
        {"Shrine-W_SmallShrine", "神殿西回廊_小社"},
        {"Shrine-W_FrontPier", "神殿西回廊_桟橋前"},
        {"Shrine-W_HiddenRm", "神殿西回廊_隠し部屋"},
        {"Shrine-W_WestBridge", "神殿西回廊_西橋"},
        {"Shrine-W_MainBridge", "神殿西回廊_中央橋"},
        {"Shrine-W_SouthBridge", "神殿西回廊_南橋"},
        {"Shrine-W_SouthWestBridge", "神殿西回廊_南西橋"},
        {"Shrine-W_SouthEastBridge", "神殿西回廊_南東橋"},
        {"Shrine-W_Pier", "神殿西回廊_桟橋"},
        {"Shrine-W_Entrance", "神殿西回廊_入口"},
        {"Shrine-W_ScalesRm", "神殿西回廊_秤部屋"},
        {"PurificationHall", "祓殿"},
        {"Shrine-E_Entrance", "神殿東回廊_入口"},
        {"Shrine-E_FrontNorthShrine", "神殿東回廊_北社前"},
        {"Shrine-E_NorthShrine", "神殿東回廊_北社"},
        {"Shrine-E_WestShrine", "神殿東回廊_西社"},
        {"Shrine-E_EastShrine", "神殿東回廊_東社"},
        {"Shrine-E_BigTorii", "神殿東回廊_大鳥居"},
        {"Shrine-E_SmallTorii", "神殿東回廊_小鳥居"},
        {"Shrine-E_Well", "神殿東回廊_井戸"},
        {"Shrine-E_MainBridge", "神殿東回廊_大橋"},
        {"Shrine-E_ShrineOffice", "神殿東回廊_社務所"},
        {"Shrine-E_ExhibitionRm", "神殿東回廊_展示室"},
        {"MainShrine", "本殿"},
        {"MainShrine_Performance", "本殿演出用"},
        {"Maze_Area1", "迷路_エリア1"},
        {"Maze_Area2", "迷路_エリア2"},
        {"Maze_Area3", "迷路_エリア3"},
        {"Maze_Area4", "迷路_エリア4"},
        {"Maze_Outside", "迷路_外"},
        {"Hotel_Outside_Epilogue", "ホテル外観_エピローグ用"},
        {"DLC_Hole_Bottom1", "[DLC] 大穴_最下層1"},
        {"DLC_Hole_Bottom2", "[DLC] 大穴_最下層2"},
        {"DLC_Hole_Bottom3", "[DLC] 大穴_最下層3"},
        {"DLC_Hole_Level3", "[DLC] 大穴_三層"},
        {"DLC_Hole_Level2", "[DLC] 大穴_二層"},
        {"DLC_Hole_Level1", "[DLC] 大穴_一層"},
        {"DLC_Hotel_Outside", "[DLC] 新館外"},
        {"DLC_Outside_Epilogue", "[DLC] 外_エピローグ用"},
        {"DLC_Hotel_Outside_Epilogue", "[DLC] 新館外_エピローグ用"},
        {"DLC_PurificationHall_Epilogue", "[DLC] 祓殿_エピローグ用"},
        {"DLC_Hole_Level1_Epilogue", "[DLC] 大穴_一層_エピローグ用"},
        {"DLC_Hole_Bottom3_Timeup", "[DLC] 大穴_火薬庫"},
        {"DLC_Hole_Bottom3_SafeArea", "[DLC] 大穴_火薬庫"},
        {"DLC_Hole_Level4", "[DLC] 大穴_四層"},
        {"DLC_Hotel_1FPassageToOld", "[DLC] 新館_1F旧館通路"},
        {"DLC_Hotel_2FLobby", "[DLC] 新館_2Fロビー"},
        {"DLC_Hotel_2FRestr", "[DLC] 新館_2Fレストラン"},
        {"DLC_Hotel_2FEVHall", "[DLC] 新館_2FEVホール"},
        {"DLC_Hotel_2FEastPassage", "[DLC] 新館_2F廊下東"},
        {"DLC_Hotel_2FPassageToOld", "[DLC] 新館_2F旧館通路"},
        {"DLC_Hotel_3FEVHall", "[DLC] 新館_3FEVホール"},
        {"DLC_Hotel_Front3FEVHall", "[DLC] 新館_3FEV前廊下"},
        {"DLC_Hotel_Rm301", "[DLC] 新館_301号室"},
        {"DLC_Hotel_Rm302", "[DLC] 新館_302号室"},
        {"DLC_Hotel_Rm303", "[DLC] 新館_303号室"},
        {"DLC_Hotel_Rm305", "[DLC] 新館_305号室"},
        {"DLC_Hotel_Rm306", "[DLC] 新館_306号室"},
        {"DLC_Hotel_Rm307", "[DLC] 新館_307号室"},
        {"DLC_Hotel_Rm308", "[DLC] 新館_308号室"},
        {"DLC_Hotel_Rm310", "[DLC] 新館_310号室"},
        {"DLC_Hotel_3FPassage", "[DLC] 新館_3F廊下"},
        {"DLC_Hotel_4FEVHall", "[DLC] 新館_4FEVホール"},
        {"DLC_Hotel_Front4FEVHall", "[DLC] 新館_4FEV前廊下"},
        {"DLC_Hotel_Rm401", "[DLC] 新館_401号室"},
        {"DLC_Hotel_Rm406", "[DLC] 新館_406号室"},
        {"DLC_Hotel_Rm407", "[DLC] 新館_407号室"},
        {"DLC_Hotel_Rm408", "[DLC] 新館_408号室"},
        {"DLC_Hotel_4FPassage", "[DLC] 新館_4F廊下"},
        {"DLC_UnknownBedroom", "[DLC] 見知らぬ寝室"},
        {"DLC_SmallRm", "[DLC] 小部屋"},
        {"DLC_VerticalRm", "[DLC] 縦長部屋"},
        {"DLC_DollsRm", "[DLC] 人形部屋"},
        {"DLC_FireplaceRm", "[DLC] 暖炉部屋"},
        {"DLC_MediumRm", "[DLC] 中部屋"},
        {"DLC_StaircaseRm", "[DLC] 階段部屋"},
        {"DLC_Old_PassageToHotel", "[DLC] 旧館_新館通路"},
        {"DLC_Old_Entrance", "[DLC] 旧館_エントランス"},
        {"DLC_Old_Restr", "[DLC] 旧館_食堂"},
        {"DLC_Old_1FPassage", "[DLC] 旧館_1F廊下"},
        {"DLC_Old_1FDistantStairs", "[DLC] 旧館_1F離れ階段"},
        {"DLC_Old_1FWC", "[DLC] 旧館_1Fトイレ"},
        {"DLC_Old_Office", "[DLC] 旧館_事務室"},
        {"DLC_Old_2FWestPassage", "[DLC] 旧館_2F廊下西"},
        {"DLC_Old_Rm210", "[DLC] 旧館_210号室"},
        {"DLC_Old_Rm213", "[DLC] 旧館_213号室"},
        {"DLC_Old_BFDistantStairs", "[DLC] 旧館_地下離れ階段"},
        {"DLC_Old_HangingScrollRm", "[DLC] 旧館_掛け軸展示室"},
        {"DLC_Old_BFExhibitionRm", "[DLC] 旧館_地下展示室"},
        {"DLC_Old_WestBlueLotus", "[DLC] 旧館_青蓮の池"},
        {"DLC_Old_CorridorRoof", "[DLC] 旧館外_渡り廊下屋根"},
        {"DLC_Cave_CenterPassage", "[DLC] 洞窟_中央通路"},
        {"DLC_Cave_EastPassage", "[DLC] 洞窟_東通路"},
        {"DLC_Cave_SouthRm", "[DLC] 洞窟_南部屋"},
        {"DLC_Cave_FrontCell", "[DLC] 洞窟_牢屋前"},
        {"DLC_Cave_WestCell", "[DLC] 洞窟_西牢屋"},
        {"DLC_Cave_EastCell", "[DLC] 洞窟_東牢屋"},
        {"DLC_Cave_Entrance", "[DLC] 洞窟_入口"},
        {"DLC_Cave_CenterPassage_WayBack", "[DLC] 洞窟_中央通路"},
        {"DLC_Cave_EastPassage_WayBack", "[DLC] 洞窟_東通路"},
        {"DLC_Cave_HiddenPassage", "[DLC] 洞窟_隠し通路"},
        {"DLC_Cave_LeakyRm", "[DLC] 洞窟_雫部屋"},
        {"DLC_Cave_EggsRm", "[DLC] 洞窟_卵部屋"},
        {"DLC_Cave_WellBottom", "[DLC] 洞窟_井戸の底"},
        {"DLC_PurificationHall", "[DLC] 祓殿"},
        {"DLC_Shrine-E_Entrance", "[DLC] 神殿東回廊_入口"},
        {"DLC_Shrine-E_FrontNorthShrine", "[DLC] 神殿東回廊_北社前"},
        {"DLC_Shrine-E_NorthShrine", "[DLC] 神殿東回廊_北社"},
        {"DLC_Shrine-E_WestShrine", "[DLC] 神殿東回廊_西社"},
        {"DLC_Shrine-E_EastShrine", "[DLC] 神殿東回廊_東社"},
        {"DLC_Shrine-E_BigTorii", "[DLC] 神殿東回廊_大鳥居"},
        {"DLC_Shrine-E_SmallTorii", "[DLC] 神殿東回廊_小鳥居"},
        {"DLC_Shrine-E_Well", "[DLC] 神殿東回廊_井戸"},
        {"DLC_Shrine-E_MainBridge", "[DLC] 神殿東回廊_大橋"},
        {"DLC_Shrine-E_ShrineOffice", "[DLC] 神殿東回廊_社務所"},
        {"DLC_Shrine-E_ExhibitionRm", "[DLC] 神殿東回廊_展示室"},
        {"DLC_Shrine-E_HiddenShrine", "[DLC] 神殿東回廊_隠し社"},
        {"DLC_MainShrine", "[DLC] 本殿"}
    };
    vars.SceneNames = names;

    // 編號：依上面 names 的順序（插入順序）從 001 開始。
    // 設定畫面與 Room 變數都用同一個字串，例如「001 新館_外観」。
    // 地圖網站右邊的 "ASL Name" 也是這個字串 (maps/steamonsen/asl.json，用 build_onsen_asl.py 產生)。
    // ※ 在中間新增房間會讓後面的編號全部往後移，要重新產生 asl.json。
    var labels = new Dictionary<string, string>();
    int no = 0;
    foreach (var kv in names)
    {
        no++;
        labels[kv.Key] = no.ToString("000") + " " + kv.Value;
        settings.Add(kv.Key, false, labels[kv.Key]);
    }
    vars.SceneLabels = labels;
    vars.lastRoom = "\u0000";   // 一定不等於任何場景名稱（含 null），讓第一次一定會設定

    vars.SplitDone = new HashSet<string>();

    vars.toName = (Func<string, string>)(asset =>
        asset != null && labels.ContainsKey(asset) ? labels[asset] : asset);

    vars.dlcStart = false;
}

init
{
    vars.Instance = vars.Uhara.CreateTool("Unity", "IL2CPP", "Instance");
    vars.Utils = vars.Uhara.CreateTool("Unity", "Utils");

    var ptr = vars.Instance.Get("GameScene", "Instance", "<CurrentMap>k__BackingField",
                                "<MapData>k__BackingField", "0x20", "0x14");
    vars.Resolver.WatchString("CurrentSceneName", ptr.Base, ptr.Offsets);
}

update
{
    vars.Uhara.Update();

    current.activeScene = vars.Utils.GetActiveSceneName() ?? current.activeScene;

    if (current.CurrentSceneName != old.CurrentSceneName)
        print(old.CurrentSceneName + " → " + current.CurrentSceneName
            + "  (" + vars.toName(old.CurrentSceneName) + " → " + vars.toName(current.CurrentSceneName) + ")");

    if (current.activeScene != old.activeScene)
    {
        print(old.activeScene + " - > " + current.activeScene);
    }

    // 目前房間 → LiveSplit 自訂變數 "Room" (例: 「001 新館_外観」)。
    // 顯示：Layout 加 Text 元件，勾 Custom Variable，變數名稱填 Room。
    string scene = current.CurrentSceneName;
    if (scene != vars.lastRoom)
    {
        vars.lastRoom = scene;
        try { timer.Run.Metadata.SetCustomVariable("Room", scene == null ? "" : vars.toName(scene)); }
        catch (Exception ex) { print("[aooniB] SetCustomVariable failed: " + ex.Message); }
    }
}

exit
{
    vars.lastRoom = "\u0000";
    try { timer.Run.Metadata.SetCustomVariable("Room", ""); } catch (Exception) { }
}

start
{
    // 新遊戲
    if (current.CurrentSceneName != old.CurrentSceneName && current.CurrentSceneName == "Hotel_Outside")
        return true;

    if (!vars.dlcStart && current.activeScene == "BonusGameScene" && current.CurrentSceneName == "DLC_UnknownBedroom")
        return true;
}

onStart
{
    if (current.activeScene == "BonusGameScene" && current.CurrentSceneName == "DLC_UnknownBedroom")
    {
        vars.dlcStart = true;
        print("DLC Start");
    }
}

split
{
    var s = current.CurrentSceneName;
    if (s == null || s == old.CurrentSceneName)
        return false;

    // 有勾選，且 Add 成功（代表之前沒分過）才分段
    return settings.ContainsKey(s) && settings[s]
        && ((HashSet<string>)vars.SplitDone).Add(s);
}

reset
{
    // activeScene 切換到 TitleScene 時重置
    if (current.activeScene != old.activeScene && (current.activeScene == "TitleScene" 
    || current.activeScene == "BonusGameTitleMenuScene"))
    {
        return true;
    }
}


onReset
{
    ((HashSet<string>)vars.SplitDone).Clear();
    vars.dlcStart = false;
}