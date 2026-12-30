// Unrailed! Endless auto splitter (single file, no DLL needed)
// Objects are recognised by their .NET type token (MethodTable + 0x0A).
// Tokens and field offsets belong to the current game build; see the tables in startup.
state("UnrailedGame") { }

startup
{
    settings.Add("split_continue", true, "Split at every station when Continue completes");
    settings.Add("split_station", false, "Split when the train arrives at a station");
    settings.Add("split_biome", false, "Split when the train enters a new biome");
    settings.Add("split_end", true, "Final split (credits engine, Continue bar full)");
    settings.Add("split_ping", true, "Split on the ping sound (shortly before the Continue bar is full)");
    settings.Add("reset_menu", true, "Reset in lobby / title menu");
    settings.Add("reset_gameover", true, "Reset on Game Over");
    settings.Add("reset_restart", true, "Reset on Restart (a new map is generated)");

    // ---- type tokens (change after a game update) ----
    vars.T_GAME = 0x45A;    // H.HR  game singleton
    vars.T_SCREENS = 0x5A4; // I.IJ  screen manager
    vars.T_WORLD = 0x8C2;   // j.jh
    vars.T_TRAIN = 0x428;   // n.nN  Endless locomotive (o.oF derives from it)
    vars.T_TIMER = 0x490;    // H.Hy  countdown timer

    // seconds between the ping sound and the moment the bar is really full
    vars.PING_LEAD = 0.30f;

    vars.screenNames = new Dictionary<int, string> {
        { 0x774, "title" }, { 0x6E4, "lobby" }, { 0x776, "mapgen" },
        { 0x76A, "game" }, { 0x58A, "pause" }, { 0x76C, "gameover" }
    };

    vars.has = (Func<string, string, bool>)((list, name) =>
        Array.IndexOf((list ?? "").Split(','), name) >= 0);
}

init
{
    var proc = game;

    // ---- raw reads ----
    Func<long, int, byte[]> bytes = (address, count) =>
        address < 0x10000 || address > 0x7FFFFFFFFFFFL ? null : proc.ReadBytes((IntPtr)address, count);
    Func<long, long> q = address => { var b = bytes(address, 8); return b == null ? 0L : BitConverter.ToInt64(b, 0); };
    Func<long, int> d = address => { var b = bytes(address, 4); return b == null ? 0 : BitConverter.ToInt32(b, 0); };

    long module = 0;   // loader module of the game assembly, learnt from H.HR
    long slot = 0;     // address that holds the H.HR singleton reference

    // token of the object's type, or -1 if it is not a type of the game assembly
    Func<long, int> token = obj =>
    {
        long mt = q(obj) & ~7L;
        var h = mt == 0 ? null : bytes(mt, 0x20);
        if (h == null || BitConverter.ToInt64(h, 0x18) != module) return -1;
        return BitConverter.ToUInt16(h, 0x0A);
    };

    Func<long, bool> isGame = obj =>
        token(obj) == vars.T_GAME && token(q(obj + 0x10)) == vars.T_SCREENS;

    // ---- one-time search for the singleton, in the background ----
    var cancel = new System.Threading.CancellationTokenSource();
    vars.cancel = cancel;
    Action search = () =>
    {
        while (slot == 0 && !cancel.IsCancellationRequested)
        {
            try
            {
                var pages = new List<MemoryBasicInformation>(proc.MemoryPages());

                // 1. MethodTables that look like H.HR: base size 0x110, token 0x45A
                var tables = new Dictionary<long, long>();   // MethodTable -> module
                foreach (var page in pages)
                {
                    if (cancel.IsCancellationRequested) break;
                    var data = bytes((long)page.BaseAddress, (int)(ulong)page.RegionSize);
                    if (data == null) continue;
                    for (int i = 0; i + 0x20 <= data.Length; i += 8)
                    {
                        if (BitConverter.ToInt32(data, i + 4) != 0x110 ||
                            BitConverter.ToUInt16(data, i + 0x0A) != vars.T_GAME) continue;
                        long mod = BitConverter.ToInt64(data, i + 0x18);
                        if (mod > 0x10000) tables[(long)page.BaseAddress + i] = mod;
                    }
                }

                // 2. JIT code of H.HR.A(): mov reg, <static slot>
                long fallback = 0;
                foreach (var page in pages)
                {
                    if (tables.Count == 0 || slot != 0) break;
                    if (cancel.IsCancellationRequested) break;
                    bool code = ((int)page.Protect & 0xF0) != 0;
                    var data = bytes((long)page.BaseAddress, (int)(ulong)page.RegionSize);
                    if (data == null) continue;
                    if (code)
                    {
                        for (int i = 0; i + 10 <= data.Length; i++)
                        {
                            if ((data[i] != 0x48 && data[i] != 0x49) || (data[i + 1] & 0xF8) != 0xB8) continue;
                            long address = BitConverter.ToInt64(data, i + 2);
                            if ((address & 7) != 0) continue;
                            long obj = q(address);
                            long mt = obj == 0 ? 0 : q(obj) & ~7L;
                            long mod;
                            if (!tables.TryGetValue(mt, out mod)) continue;
                            module = mod;
                            if (isGame(obj)) { slot = address; break; }
                        }
                    }
                    if (fallback == 0)
                    {
                        // remember any instance in case the code search finds nothing
                        for (int i = 0; i + 0x18 <= data.Length; i += 8)
                        {
                            long mod;
                            if (!tables.TryGetValue(BitConverter.ToInt64(data, i), out mod)) continue;
                            module = mod;
                            if (isGame((long)page.BaseAddress + i)) { fallback = (long)page.BaseAddress + i; break; }
                        }
                    }
                }

                if (slot != 0) print("[Unrailed] found static slot " + slot.ToString("X"));
                else if (fallback != 0)
                {
                    print("[Unrailed] static slot not found, using instance " + fallback.ToString("X"));
                    slot = -fallback;   // negative = the object address itself
                    module = q(q(fallback) + 0x18);
                }
            }
            catch (Exception e) { print("[Unrailed] search failed: " + e.Message); }

            if (slot == 0) cancel.Token.WaitHandle.WaitOne(3000);
        }
    };
    new System.Threading.Thread(() => search()) { IsBackground = true }.Start();

    // ---- per tick ----
    Func<long, List<long>> list = obj =>
    {
        var result = new List<long>();
        if (obj == 0) return result;
        long items = q(obj + 8);
        int count = d(obj + 0x18);
        for (int i = 0; items != 0 && i < count && i < 64; i++) result.Add(q(items + 16 + i * 8));
        return result;
    };

    Func<long, bool> isTrain = obj =>
    {
        long mt = q(obj) & ~7L;
        for (int depth = 0; depth < 4 && mt != 0; depth++)
        {
            var h = bytes(mt, 0x20);
            if (h == null || BitConverter.ToInt64(h, 0x18) != module) return false;
            if (BitConverter.ToUInt16(h, 0x0A) == vars.T_TRAIN) return true;
            mt = BitConverter.ToInt64(h, 0x10);
        }
        return false;
    };

    Func<byte[], int, float> single = (data, offset) => BitConverter.ToSingle(data, offset);

    // Continue bar: the train's 4 second countdown. Its field offsets are learnt at run time.
    int barField = 0, leftOffset = 0;
    var fullOffsets = new List<int>();
    Func<long, float> barLeft = train =>
    {
        if (barField == 0)
        {
            var fields = bytes(train, 0x300);
            for (int i = 8; fields != null && barField == 0 && i + 8 <= fields.Length; i += 8)
            {
                long candidate = BitConverter.ToInt64(fields, i);
                if (candidate < 0x10000 || (candidate & 7) != 0 || token(candidate) != vars.T_TIMER) continue;
                var t = bytes(candidate, 0x30);
                for (int k = 8; t != null && k + 4 <= t.Length; k += 4)
                    if (single(t, k) == 4f) { barField = i; break; }
            }
            if (barField == 0) return -100f;
        }

        long countdown = q(train + barField);
        var data = token(countdown) == vars.T_TIMER ? bytes(countdown, 0x30) : null;
        if (data == null) return -100f;

        // duration and remaining time are both 4.0 while idle; only the remaining time moves
        if (leftOffset == 0)
        {
            for (int k = 8; k + 4 <= data.Length; k += 4)
                if (single(data, k) == 4f && !fullOffsets.Contains(k)) fullOffsets.Add(k);
            foreach (int k in fullOffsets)
                if (single(data, k) < 4f && single(data, k) > 0f) leftOffset = k;
        }
        return leftOffset == 0 ? 4f : single(data, leftOffset);
    };

    long cachedArray = 0, cachedOffset = 0;
    var rescan = System.Diagnostics.Stopwatch.StartNew();

    // entity containers (n.na) of all loaded worlds, newest first
    var containers = new List<long>();
    long hadTrain = 0;

    Func<long> findTrain = () =>
    {
        foreach (long entities in containers)
        {
            long array = q(q(entities + 8) + 0x10);   // n.na.CpY -> A.g.f
            if (array == 0 || array != cachedArray) continue;
            long hit = q(array + cachedOffset);
            if (isTrain(hit) && q(hit + 8) == entities) return hadTrain = hit;
        }
        // search at once if the train just moved, otherwise at most 4 times a second
        if (hadTrain == 0 && rescan.ElapsedMilliseconds < 250) return 0;
        rescan.Restart();
        hadTrain = 0;

        foreach (long entities in containers)
        {
            long array = q(q(entities + 8) + 0x10);
            int length = array == 0 ? 0 : d(array + 8);
            if (length <= 0 || length > 1000000) continue;
            var data = bytes(array + 16, length * 24);   // 24 bytes per entry
            if (data == null) continue;
            for (int i = 0; i + 8 <= data.Length; i += 8)
            {
                long candidate = BitConverter.ToInt64(data, i);
                if (candidate < 0x10000 || (candidate & 7) != 0) continue;
                if (!isTrain(candidate) || q(candidate + 8) != entities) continue;
                cachedArray = array;
                cachedOffset = 16 + i;
                return hadTrain = candidate;
            }
        }
        return 0;
    };

    // why is there no train? list the worlds and the entity types in them
    vars.describe = (Func<string>)(() =>
    {
        long instance = slot > 0 ? q(slot) : -slot;
        var text = new System.Text.StringBuilder();
        foreach (long world in list(q(instance + 0x80)))
        {
            long entities = q(world + 0x28);
            long array = q(q(entities + 8) + 0x10);
            int length = array == 0 ? 0 : d(array + 8);
            text.Append(" | world " + token(world).ToString("x") + " capacity=" + length);
            var data = length <= 0 || length > 1000000 ? null : bytes(array + 16, length * 24);
            if (data == null) continue;
            var seen = new HashSet<long>();
            var types = new SortedDictionary<int, int>();
            for (int i = 0; i + 8 <= data.Length; i += 8)
            {
                long candidate = BitConverter.ToInt64(data, i);
                if (candidate < 0x10000 || (candidate & 7) != 0 || !seen.Add(candidate)) continue;
                int t = token(candidate);
                if (t < 0) continue;
                if (!types.ContainsKey(t)) types[t] = 0;
                types[t]++;
            }
            foreach (var pair in types) text.Append(" " + pair.Key.ToString("x") + ":" + pair.Value);
        }
        return text.Length == 0 ? " no worlds" : text.ToString();
    });

    vars.screens = "";
    vars.train = 0L;
    vars.read = (Func<bool>)(() =>
    {
        if (slot == 0) return false;
        long instance = slot > 0 ? q(slot) : -slot;
        if (!isGame(instance)) return false;

        var names = new List<string>();
        foreach (long screen in list(q(q(instance + 0x10) + 0x10)))   // aQt.aXq
        {
            int t = token(screen);
            string name;
            names.Add(vars.screenNames.TryGetValue(t, out name) ? name : t.ToString("x"));
        }
        vars.screens = string.Join(",", names.ToArray());

        containers.Clear();
        foreach (long world in list(q(instance + 0x80)))              // aqw
            if (token(world) == vars.T_WORLD) containers.Insert(0, q(world + 0x28));
        vars.train = findTrain();
        return true;
    });
    vars.readInt = d;
    vars.barLeft = barLeft;

    vars.newMap = false;
    vars.endless = false;
    vars.go = false;

    current.screens = "";
    current.train = false;
    current.state = -1;
    current.biome = -1;
    current.arrivalBiome = -1;
    current.bar = 4f;
    vars.pingTime = System.Diagnostics.Stopwatch.StartNew();
    vars.diagTime = System.Diagnostics.Stopwatch.StartNew();
    vars.continued = false;   // already split for the current station
    vars.diagText = "";
}

update
{
    if (!vars.read()) return false;

    long train = vars.train;
    current.screens = vars.screens;
    current.train = train != 0;
    if (train != 0)
    {
        current.state = vars.readInt(train + 0x23C);
        current.biome = vars.readInt(train + 0x238);
        current.arrivalBiome = vars.readInt(train + 0xE0);
        float left = vars.barLeft(train);
        if (left > -50f) current.bar = left;
    }

    // a new station can split again once the train is driving
    if (current.state == 1 || current.state == 0) vars.continued = false;

    vars.go = false;
    if (vars.has(current.screens, "mapgen"))
    {
        if (!vars.newMap) { vars.newMap = true; vars.endless = false; }
        if (current.train) vars.endless = true;
    }
    else if (vars.newMap && vars.has(current.screens, "game"))
    {
        // first frame after the map generation screen
        vars.go = vars.endless || current.train;
        vars.newMap = false;
    }
    else if (vars.has(current.screens, "lobby") || vars.has(current.screens, "title"))
    {
        vars.newMap = false;
    }

    if (current.screens != old.screens || current.state != old.state || current.biome != old.biome)
        print("[Unrailed] screens=" + current.screens + " state=" + current.state + " biome=" + current.biome + " train=" + current.train);

    if (!current.train && vars.has(current.screens, "game") && vars.diagTime.ElapsedMilliseconds > 3000)
    {
        vars.diagTime.Restart();
        string text = vars.describe();
        if (text != vars.diagText) print("[Unrailed] no train:" + text);
        vars.diagText = text;
    }

    // every possible split point, printed whether or not the settings split there
    Action<string> point = what => print("[Unrailed] POINT " + what + " | time=" + timer.CurrentTime.RealTime +
        " biome=" + current.biome + " next=" + current.arrivalBiome);

    if (current.train && old.state == 1 && (current.state == 2 || (current.state == 3 && current.arrivalBiome == 6)))
        point("arrived at station");
    if (old.bar > vars.PING_LEAD && current.bar <= vars.PING_LEAD)
    {
        vars.pingTime.Restart();
        point("Continue ping (" + current.bar.ToString("0.000") + " s left)");
    }
    if (old.bar > 0f && current.bar <= 0f)
        point("Continue bar full (" + vars.pingTime.ElapsedMilliseconds + " ms after ping)");
    if (current.train && old.state == 3 && current.state == 1)
        point("left station");
    if (current.train && old.biome >= 0 && current.biome != old.biome)
        point("biome changed " + old.biome + " -> " + current.biome);
}

start
{
    return vars.go;
}

split
{
    if (!current.train || old.state < 0) return false;

    // the Continue bar passes the ping point (or becomes full)
    float mark = settings["split_ping"] ? vars.PING_LEAD : 0f;
    bool reached = old.bar > mark && current.bar <= mark;

    // chy (next biome) is 8 for the credits engine; 0 means the biome stays
    // (old values: the game may already have switched biome in the same tick)
    Func<string, bool> fire = why => { print("[Unrailed] >>> SPLIT (" + why + ") | time=" + timer.CurrentTime.RealTime); return true; };
    if (reached && old.arrivalBiome == 8 && old.biome != 8) return settings["split_end"] && fire("end");
    if (reached && settings["split_continue"] && !vars.continued)
    {
        vars.continued = true;
        return fire("continue");
    }
    if (reached && settings["split_biome"] && old.arrivalBiome > 0 && old.arrivalBiome != old.biome) return fire("new biome");

    // driving(1) -> at station(2); biome 6 stations go 1 -> 3 directly
    if (settings["split_station"] && old.state == 1 &&
        (current.state == 2 || (current.state == 3 && current.arrivalBiome == 6))) return fire("station");
}

reset
{
    Func<string, bool> appeared = name => vars.has(current.screens, name) && !vars.has(old.screens, name);
    if (settings["reset_menu"] && (appeared("lobby") || appeared("title"))) return true;
    if (settings["reset_gameover"] && appeared("gameover")) return true;
    return settings["reset_restart"] && appeared("mapgen");
}

exit
{
    if (((IDictionary<string, object>)vars).ContainsKey("cancel")) vars.cancel.Cancel();
}

shutdown
{
    if (((IDictionary<string, object>)vars).ContainsKey("cancel")) vars.cancel.Cancel();
}
