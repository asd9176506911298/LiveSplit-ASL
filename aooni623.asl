// Ao Oni 6.23
// Japanese: RGSS103J.dll (TimeDateStamp 0x4643E49E)
// English / Italian: RGSS102E.dll (TimeDateStamp 0x42C8AC9A)
// Reads Ruby 1.8 structures directly, so no pointer scan is needed.
state("Game") {}

startup
{
    settings.Add("items", true, "アイテム初回入手でスプリット");
    settings.Add("item1", false, "01 図書室の鍵", "items");
    settings.Add("item2", false, "02 寝室の鍵", "items");
    settings.Add("item3", false, "03 子供部屋の鍵", "items");
    settings.Add("item4", false, "04 ＋ドライバー", "items");
    settings.Add("item5", false, "05 地下室の鍵", "items");
    settings.Add("item6", false, "06 皿の破片", "items");
    settings.Add("item7", false, "07 ドアノブ", "items");
    settings.Add("item8", false, "08 ライターオイル", "items");
    settings.Add("item9", false, "09 洗剤", "items");
    settings.Add("item10", false, "10 ハンカチ", "items");
    settings.Add("item11", false, "11 ハンカチ", "items");
    settings.Add("item12", false, "12 ライター", "items");
    settings.Add("item13", false, "13 ＋ドライバーの芯", "items");
    settings.Add("item14", false, "14 －ドライバーの芯", "items");
    settings.Add("item15", false, "15 －ドライバー", "items");
    settings.Add("item16", false, "16 地下牢の鍵", "items");
    settings.Add("item17", false, "17 別館の鍵", "items");
    settings.Add("item18", false, "18 屋根裏部屋の鍵", "items");
    settings.Add("item19", false, "19 玄関の鍵", "items");
    settings.Add("item20", false, "20 地下室の鍵", "items");
    settings.Add("item21", false, "21 絵本", "items");
    settings.Add("item22", false, "22 しおり", "items");
    settings.Add("item23", false, "23 酢", "items");
    settings.Add("item24", false, "24 円盤", "items");
    settings.Add("item25", false, "25 金属の棒", "items");
    settings.Add("item26", false, "26 赤い鍵", "items");
    settings.Add("item27", false, "27 格子戸の鍵", "items");
    settings.Add("item28", false, "28 人形", "items");
    settings.Add("item29", false, "29 人形の頭", "items");
    settings.Add("item30", false, "30 赤い石", "items");
    settings.Add("item31", false, "31 青い石", "items");
    settings.Add("item32", false, "32 電球", "items");
    settings.Add("item33", false, "33 隠し扉の鍵", "items");
    settings.Add("item34", false, "34 裏口の鍵", "items");
    settings.Add("item35", false, "35 書斎の鍵", "items");
    settings.Add("item36", false, "36 地下室の鍵", "items");
    settings.Add("item37", false, "37 棒", "items");
    settings.Add("item38", false, "38 サイコロ", "items");
    settings.Add("item39", false, "39 縄ばしご", "items");
    settings.Add("item40", false, "40 青いピース", "items");
    settings.Add("item41", false, "41 青いピース", "items");
    settings.Add("item42", false, "42 青いピース", "items");
    settings.Add("rooms", true, "部屋に初めて入った時にスプリット");
    settings.Add("map1", false, "001 図書室", "rooms");
    settings.Add("map2", false, "002 地下廊下１", "rooms");
    settings.Add("map3", false, "003 オープニング", "rooms");
    settings.Add("map4", false, "004 1F", "rooms");
    settings.Add("map5", false, "005 和室１", "rooms");
    settings.Add("map6", false, "006 タケシ", "rooms");
    settings.Add("map7", false, "007 物置", "rooms");
    settings.Add("map8", false, "008 ピアノ", "rooms");
    settings.Add("map9", false, "009 浴室前", "rooms");
    settings.Add("map10", false, "010 →", "rooms");
    settings.Add("map11", false, "011 台所", "rooms");
    settings.Add("map12", false, "012 座敷牢", "rooms");
    settings.Add("map13", false, "013 2F", "rooms");
    settings.Add("map14", false, "014 階段", "rooms");
    settings.Add("map15", false, "015 浴室", "rooms");
    settings.Add("map16", false, "016 別館", "rooms");
    settings.Add("map17", false, "017 地下室", "rooms");
    settings.Add("map18", false, "018 地下牢", "rooms");
    settings.Add("map19", false, "019 左　寝室", "rooms");
    settings.Add("map20", false, "020 3F", "rooms");
    settings.Add("map21", false, "021 森の道", "rooms");
    settings.Add("map22", false, "022 地下室２", "rooms");
    settings.Add("map23", false, "023 別館地下１", "rooms");
    settings.Add("map24", false, "024 寝室", "rooms");
    settings.Add("map25", false, "025 子供部屋", "rooms");
    settings.Add("map26", false, "026 屋根裏部屋", "rooms");
    settings.Add("map27", false, "027 地下室右", "rooms");
    settings.Add("map28", false, "028 トイレ", "rooms");
    settings.Add("map29", false, "029 外3", "rooms");
    settings.Add("map30", false, "030 外4", "rooms");
    settings.Add("map31", false, "031 1F", "rooms");
    settings.Add("map32", false, "032 ブレーカー室", "rooms");
    settings.Add("map33", true, "033 エンディング", "rooms");
    settings.Add("map34", false, "034 別館１階から外へ", "rooms");
    settings.Add("map35", false, "035 おまけ", "rooms");
    settings.Add("map36", false, "036 オープニング", "rooms");
    settings.Add("map38", false, "038 バスタブ部屋", "rooms");
    settings.Add("map39", false, "039 別館地下牢", "rooms");
    settings.Add("map40", false, "040 地下廊下２", "rooms");
    settings.Add("map41", false, "041 しん部屋", "rooms");
    settings.Add("map42", false, "042 →", "rooms");
    settings.Add("map43", false, "043 卓郎部屋", "rooms");
    settings.Add("map44", false, "044 地下牢", "rooms");
    settings.Add("map45", false, "045 物置", "rooms");
    settings.Add("map46", false, "046 上", "rooms");
    settings.Add("map47", false, "047 別館２階", "rooms");
    settings.Add("map48", false, "048 外２", "rooms");
    settings.Add("map49", false, "049 廃墟１F", "rooms");
    settings.Add("map50", false, "050 廃墟２F", "rooms");
    settings.Add("map51", false, "051 タンス部屋", "rooms");
    settings.Add("map52", false, "052 別館３階", "rooms");
    settings.Add("map53", false, "053 パズル部屋", "rooms");
    settings.Add("map54", false, "054 人形部屋", "rooms");
    settings.Add("map55", false, "055 日記部屋", "rooms");
    settings.Add("map56", false, "056 食堂", "rooms");
    settings.Add("map57", false, "057 サイコロ部屋", "rooms");
    settings.Add("map58", false, "058 教会", "rooms");
    settings.Add("map59", false, "059 3階部屋", "rooms");
    settings.Add("map60", false, "060 パズル", "rooms");
    settings.Add("map61", false, "061 左上", "rooms");
    settings.Add("map62", false, "062 左下", "rooms");
    settings.Add("map63", false, "063 右上", "rooms");
    settings.Add("map64", false, "064 右下", "rooms");
    settings.Add("map65", false, "065 廃墟地階", "rooms");
    settings.Add("map66", false, "066 廊下", "rooms");
    settings.Add("map67", false, "067 パズル道", "rooms");
    settings.Add("map68", false, "068 動物園", "rooms");
    settings.Add("map69", false, "069 タンス部屋", "rooms");
    settings.Add("map70", false, "070 洞窟１", "rooms");
    settings.Add("map71", false, "071 洞窟２", "rooms");
    settings.Add("map72", false, "072 ↑", "rooms");
    settings.Add("map73", false, "073 ベッド部屋", "rooms");
    settings.Add("map74", false, "074 右下", "rooms");
    settings.Add("map75", false, "075 はじめ", "rooms");
    settings.Add("map76", false, "076 右上2", "rooms");
    settings.Add("map77", false, "077 階段", "rooms");
    settings.Add("reset", true, "タイトル画面に戻ったら自動リセット");
    vars.done = new HashSet<string>();

    // 現在の部屋名 (「011 台所」の形式) を LiveSplit のカスタム変数 "Room" に出す。
    // 表示: レイアウトに Text コンポーネントを追加 → 「Custom Variable」に Room を指定。
    // 文字列は上の settings の map 設定名と同じ (地図ビューアの asl 欄と同じ表記)。
    var rooms = new Dictionary<int, string>
    {
        { 1, "001 図書室" },
        { 2, "002 地下廊下１" },
        { 3, "003 オープニング" },
        { 4, "004 1F" },
        { 5, "005 和室１" },
        { 6, "006 タケシ" },
        { 7, "007 物置" },
        { 8, "008 ピアノ" },
        { 9, "009 浴室前" },
        { 10, "010 →" },
        { 11, "011 台所" },
        { 12, "012 座敷牢" },
        { 13, "013 2F" },
        { 14, "014 階段" },
        { 15, "015 浴室" },
        { 16, "016 別館" },
        { 17, "017 地下室" },
        { 18, "018 地下牢" },
        { 19, "019 左　寝室" },
        { 20, "020 3F" },
        { 21, "021 森の道" },
        { 22, "022 地下室２" },
        { 23, "023 別館地下１" },
        { 24, "024 寝室" },
        { 25, "025 子供部屋" },
        { 26, "026 屋根裏部屋" },
        { 27, "027 地下室右" },
        { 28, "028 トイレ" },
        { 29, "029 外3" },
        { 30, "030 外4" },
        { 31, "031 1F" },
        { 32, "032 ブレーカー室" },
        { 33, "033 エンディング" },
        { 34, "034 別館１階から外へ" },
        { 35, "035 おまけ" },
        { 36, "036 オープニング" },
        { 38, "038 バスタブ部屋" },
        { 39, "039 別館地下牢" },
        { 40, "040 地下廊下２" },
        { 41, "041 しん部屋" },
        { 42, "042 →" },
        { 43, "043 卓郎部屋" },
        { 44, "044 地下牢" },
        { 45, "045 物置" },
        { 46, "046 上" },
        { 47, "047 別館２階" },
        { 48, "048 外２" },
        { 49, "049 廃墟１F" },
        { 50, "050 廃墟２F" },
        { 51, "051 タンス部屋" },
        { 52, "052 別館３階" },
        { 53, "053 パズル部屋" },
        { 54, "054 人形部屋" },
        { 55, "055 日記部屋" },
        { 56, "056 食堂" },
        { 57, "057 サイコロ部屋" },
        { 58, "058 教会" },
        { 59, "059 3階部屋" },
        { 60, "060 パズル" },
        { 61, "061 左上" },
        { 62, "062 左下" },
        { 63, "063 右上" },
        { 64, "064 右下" },
        { 65, "065 廃墟地階" },
        { 66, "066 廊下" },
        { 67, "067 パズル道" },
        { 68, "068 動物園" },
        { 69, "069 タンス部屋" },
        { 70, "070 洞窟１" },
        { 71, "071 洞窟２" },
        { 72, "072 ↑" },
        { 73, "073 ベッド部屋" },
        { 74, "074 右下" },
        { 75, "075 はじめ" },
        { 76, "076 右上2" },
        { 77, "077 階段" },
    };
    vars.roomText = (Func<int, string>)(id =>
    {
        string t;
        if (rooms.TryGetValue(id, out t)) return t;
        return id > 0 ? id.ToString("D3") : "";   // 表にない部屋 (map37 など) は番号だけ
    });
    vars.lastRoom = -1;
}

init
{
    var m = modules.FirstOrDefault(x => x.ModuleName.ToLower() == "rgss103j.dll"
                                     || x.ModuleName.ToLower() == "rgss102e.dll");
    if (m == null) throw new Exception("RGSS DLL not loaded yet");
    long dll = m.BaseAddress.ToInt64();
    bool japanese = m.ModuleName.ToLower() == "rgss103j.dll";

    // RVAs of sym_tbl and rb_global_tbl for each DLL
    long symTblRva = japanese ? 0x144534 : 0x132AE4;
    long globalTblRva = japanese ? 0x145310 : 0x1338C8;
    print("[aooni] using " + m.ModuleName);

    Func<long, uint> u32 = a => game.ReadValue<uint>((IntPtr)a);

    // st_table: +4 num_bins, +C bins ; entry: +4 key, +8 record, +C next
    Func<uint, List<uint>> entries = tbl =>
    {
        var list = new List<uint>();
        if (tbl == 0) return list;
        uint n = u32(tbl + 4), bins = u32(tbl + 12);
        if (n == 0 || n > 100000 || bins == 0) return list;
        for (uint i = 0; i < n; i++)
        {
            uint e = u32(bins + 4L * i);
            for (int d = 0; e != 0 && d < 64; d++, e = u32(e + 12L)) list.Add(e);
        }
        return list;
    };

    Func<uint, uint, uint> lookup = (tbl, key) =>
    {
        if (tbl == 0) return 0;
        uint n = u32(tbl + 4), bins = u32(tbl + 12);
        if (n == 0 || bins == 0) return 0;
        uint e = u32(bins + 4L * (key % n));
        for (int d = 0; e != 0 && d < 64; d++, e = u32(e + 12L))
            if (u32(e + 4L) == key) return u32(e + 8L);
        return 0;
    };

    // sym_tbl: name -> ID
    Func<string, uint> symId = name =>
    {
        foreach (uint e in entries(u32(dll + symTblRva)))
            if (game.ReadString((IntPtr)(long)u32(e + 4L), 64) == name) return u32(e + 8L);
        return 0;
    };

    // rb_global_tbl: global_entry -> variable -> data
    Func<uint, uint> global = id =>
    {
        uint entry = lookup(u32(dll + globalTblRva), id);
        if (entry == 0) return 0;
        uint gvar = u32(entry);
        return gvar == 0 ? 0 : u32(gvar + 4L);
    };

    // RObject: +0 flags, +8 iv_tbl
    Func<uint, uint, uint> ivar = (obj, id) =>
        (obj <= 4 || (u32(obj) & 0x3F) != 0x02) ? 0 : lookup(u32(obj + 8L), id);

    // $game_party.@items (Hash: item ID -> count)
    Func<uint, HashSet<int>> held = hash =>
    {
        var set = new HashSet<int>();
        if (hash <= 4 || (u32(hash) & 0x3F) != 0x0B) return set;
        foreach (uint e in entries(u32(hash + 8L)))
        {
            uint k = u32(e + 4L), v = u32(e + 8L);
            if ((k & 1) == 1 && (v & 1) == 1 && (v >> 1) > 0) set.Add((int)(k >> 1));
        }
        return set;
    };

    vars.symId = symId;
    vars.global = global;
    vars.ivar = ivar;
    vars.held = held;
    vars.ids = null;

    current.map = 0;
    current.mapObj = 0u;
    current.party = 0u;
    current.items = new HashSet<int>();
}

update
{
    if (vars.ids == null)
    {
        string[] names = { "$game_map", "$game_party", "@map_id", "@items" };
        var ids = new uint[names.Length];
        for (int i = 0; i < names.Length; i++)
        {
            uint id = vars.symId(names[i]);
            if (id == 0) return false;
            ids[i] = id;
            print("[aooni] " + names[i] + " = 0x" + id.ToString("X"));
        }
        vars.ids = ids;
    }

    uint mapObj = vars.global(vars.ids[0]);
    uint party = vars.global(vars.ids[1]);
    uint raw = vars.ivar(mapObj, vars.ids[2]);
    uint hash = vars.ivar(party, vars.ids[3]);

    current.mapObj = mapObj;
    current.party = party;
    current.map = (raw & 1) == 1 ? (int)(raw >> 1) : 0;
    current.items = vars.held(hash);

    if (current.map != old.map) print("[aooni] map " + old.map + " -> " + current.map);

    // 部屋が変わったらカスタム変数 Room を更新 (起動直後・スクリプト再読込後も一度設定する)
    if (current.map != vars.lastRoom)
    {
        vars.lastRoom = current.map;
        try { timer.Run.Metadata.SetCustomVariable("Room", vars.roomText(current.map)); }
        catch (Exception ex) { print("[aooni] SetCustomVariable failed: " + ex.Message); }
    }
}

exit
{
    // ゲーム終了時は表示を空にして、次回起動時に必ず再設定されるようにする
    vars.lastRoom = -1;
    try { timer.Run.Metadata.SetCustomVariable("Room", ""); } catch (Exception) { }
}

start
{
    // Start on the transition from map 75 (はじめ) to map 3 (オープニング)
    return old.map == 75 && current.map == 3;
}

reset
{
    // Reset when the map changes to 75 (はじめ), i.e. back at the title
    return settings["reset"] && old.map != 75 && current.map == 75;
}

onStart
{
    vars.done.Clear();
}

split
{
    string room = "map" + current.map;
    if (current.map != old.map && settings.ContainsKey(room) && settings[room] && vars.done.Add(room))
        return true;

    // Loading a save replaces $game_party, so skip item checks on that tick
    if (current.party != old.party) return false;
    foreach (int id in current.items)
    {
        string key = "item" + id;
        if (!old.items.Contains(id) && settings.ContainsKey(key) && settings[key] && vars.done.Add(key))
            return true;
    }
}
