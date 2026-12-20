// Henry Stickmin Collection (Steam) - Auto Splitter
// Splits once per game, when any ending of that game is reached for the first time.
// Method: polls the save files in Local Store; an ending is detected when its achievement is written to ach.sav.
// Requirement: clear data in-game before every run (ach.sav is only written the first time an achievement unlocks).

state("HenryStickmin") {}

startup {
    vars.dir = Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData)
        + @"\com.innersloth.henry.HenryFlash\Local Store\";

    // Ending achievement keys per game (stored in ach.sav as "a_" + key)
    var games = new Dictionary<string, string[]>();
    games["btb"] = new string[] { "btb_win" };
    games["etp"] = new string[] { "etp_legal", "etp_badass", "etp_sneaky" };
    games["std"] = new string[] { "std_epic", "std_aggressive", "std_undetected" };
    games["ita"] = new string[] { "ita_rpe", "ita_gspi", "ita_rbh", "ita_pbt" };
    games["ftc"] = new string[] { "ftc_ca", "ftc_tb", "ftc_iro", "ftc_pd", "ftc_gi" };
    games["ctm"] = new string[] {
        "ctm_aending", "ctm_bending", "ctm_cending", "ctm_dending", "ctm_eending",
        "ctm_fending", "ctm_gending", "ctm_hending", "ctm_jending", "ctm_kending",
        "ctm_lending", "ctm_mending1", "ctm_mending2", "ctm_nending", "ctm_pending",
        "ctm_qending"
    };
    vars.games = games;

    // Settings: untick games you are not running in the LiveSplit settings
    settings.Add("btb", true, "Breaking the Bank");
    settings.Add("etp", true, "Escaping the Prison");
    settings.Add("std", true, "Stealing the Diamond");
    settings.Add("ita", true, "Infiltrating the Airship");
    settings.Add("ftc", true, "Fleeing the Complex");
    settings.Add("ctm", true, "Completing the Mission");

    vars.Time = (Func<string, DateTime>)(name => {
        string p = vars.dir + name;
        return System.IO.File.Exists(p)
            ? System.IO.File.GetLastWriteTimeUtc(p) : DateTime.MinValue;
    });

    // Save format: raw deflate + consecutive writeUTF strings (2-byte big-endian length + UTF-8)
    vars.ReadSav = (Func<string, List<string>>)(name => {
        var list = new List<string>();
        string path = vars.dir + name;
        if (!System.IO.File.Exists(path)) return list;
        try {
            byte[] raw;
            using (var fs = new System.IO.FileStream(path,
                System.IO.FileMode.Open, System.IO.FileAccess.Read,
                System.IO.FileShare.ReadWrite))
            using (var ms = new System.IO.MemoryStream()) {
                fs.CopyTo(ms);
                raw = ms.ToArray();
            }
            using (var ds = new System.IO.Compression.DeflateStream(
                new System.IO.MemoryStream(raw),
                System.IO.Compression.CompressionMode.Decompress))
            using (var outMs = new System.IO.MemoryStream()) {
                ds.CopyTo(outMs);
                byte[] d = outMs.ToArray();
                int i = 0;
                while (i + 2 <= d.Length) {
                    int len = (d[i] << 8) | d[i + 1];
                    i += 2;
                    if (i + len > d.Length) break;
                    list.Add(System.Text.Encoding.UTF8.GetString(d, i, len));
                    i += len;
                }
            }
        } catch (Exception e) {
            print("ReadSav(" + name + ") error: " + e.Message);
        }
        return list;
    });

    // Returns the set of games that have at least one ending unlocked
    vars.Finished = (Func<List<string>, HashSet<string>>)(keys => {
        var result = new HashSet<string>();
        Dictionary<string, string[]> g = vars.games;
        foreach (var kv in g) {
            foreach (string end in kv.Value) {
                if (keys.Contains("a_" + end)) { result.Add(kv.Key); break; }
            }
        }
        return result;
    });
}

init {
    vars.mainOld = vars.Time("main.sav");
    vars.achOld  = vars.Time("ach.sav");
    vars.mainNow = vars.mainOld;
    vars.achNow  = vars.achOld;

    List<string> keys = vars.ReadSav("ach.sav");
    vars.done = vars.Finished(keys);
    vars.doSplit = false;
    vars.doReset = false;

    // main.sav must stay missing for over 0.3 s to count as a data clear
    // (the game overwrites saves via delete + rename, leaving a brief gap)
    vars.gone = new System.Diagnostics.Stopwatch();
    vars.goneLong = (vars.mainNow == DateTime.MinValue);
    vars.armed = vars.goneLong;   // Start is only allowed after a clear, when main.sav next appears

    print("dir = " + vars.dir);
    print("already finished: " + string.Join(", ", ((HashSet<string>)vars.done).ToArray()));
}

update {
    vars.mainOld = vars.mainNow;
    vars.achOld  = vars.achNow;
    vars.mainNow = vars.Time("main.sav");
    vars.achNow  = vars.Time("ach.sav");
    vars.doSplit = false;
    vars.doReset = false;

    if (vars.mainNow != vars.mainOld)
        print("main.sav changed: " + vars.mainNow);

    // Check whether main.sav has stayed missing
    System.Diagnostics.Stopwatch gone = vars.gone;
    if (vars.mainNow == DateTime.MinValue) {
        if (!gone.IsRunning) gone.Restart();
        if (!vars.goneLong && gone.ElapsedMilliseconds >= 300) {
            vars.goneLong = true;
            vars.armed = true;
            vars.doReset = true;
            vars.done = new HashSet<string>();   // Data cleared: reset the finished-games record
            print("data cleared (main.sav gone)");
        }
    } else {
        gone.Reset();
        vars.goneLong = false;
    }

    // Ignore moments when ach.sav is missing (overwrite gap)
    if (vars.achNow != vars.achOld && vars.achNow > DateTime.MinValue) {
        print("ach.sav changed: " + vars.achNow);
        List<string> keys = vars.ReadSav("ach.sav");
        HashSet<string> nowDone = vars.Finished(keys);
        HashSet<string> done = vars.done;

        foreach (string g in nowDone) {
            if (!done.Contains(g)) {
                print("game finished: " + g);
                if (settings[g]) vars.doSplit = true;
            }
        }
        vars.done = nowDone;   // Becomes an empty set after a data clear
    }
}

start {
    // main.sav reappears after a data clear (Play pressed)
    if (vars.armed && vars.mainNow > DateTime.MinValue) {
        vars.armed = false;
        return true;
    }
}

split {
    return vars.doSplit;
}

reset {
    // Data clear: main.sav missing for over 0.3 s
    return vars.doReset;
}
