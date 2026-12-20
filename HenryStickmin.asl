// Henry Stickmin Collection (Steam) - Auto Splitter
// Split = 每款遊戲「第一次通關任一結局」。
// 原理：監看 Local Store 的存檔；結局成就寫入 ach.sav 時偵測。
// 前提：每次 run 前在遊戲內「清空資料」（ach.sav 只在成就第一次解鎖時才寫入）。

state("HenryStickmin") {}

startup {
    vars.dir = Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData)
        + @"\com.innersloth.henry.HenryFlash\Local Store\";

    // 各遊戲的結局成就 key（ach.sav 內為 "a_" + key）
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

    // 設定：只跑其中幾款時可以在 LiveSplit 的 Settings 取消勾選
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

    // 存檔格式：裸 deflate + 連續 writeUTF（2 bytes 大端長度 + UTF8）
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

    // 回傳目前存檔中「已完成」的遊戲集合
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

    // main.sav 必須「持續消失」超過 0.3 秒才算清資料（避開存檔覆蓋時的短暫空窗）
    vars.gone = new System.Diagnostics.Stopwatch();
    vars.goneLong = (vars.mainNow == DateTime.MinValue);
    vars.armed = vars.goneLong;   // 下一次 main.sav 出現時才允許 Start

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

    // 判斷 main.sav 是否「持續消失」
    System.Diagnostics.Stopwatch gone = vars.gone;
    if (vars.mainNow == DateTime.MinValue) {
        if (!gone.IsRunning) gone.Restart();
        if (!vars.goneLong && gone.ElapsedMilliseconds >= 300) {
            vars.goneLong = true;
            vars.armed = true;
            vars.doReset = true;
            vars.done = new HashSet<string>();   // 清資料：結局紀錄歸零
            print("data cleared (main.sav gone)");
        }
    } else {
        gone.Reset();
        vars.goneLong = false;
    }

    // ach.sav 消失的瞬間（覆蓋空窗）直接忽略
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
        vars.done = nowDone;   // 清資料後會變回空集合
    }
}

start {
    // 清資料之後 main.sav 再次出現（按 Play）
    if (vars.armed && vars.mainNow > DateTime.MinValue) {
        vars.armed = false;
        return true;
    }
}

split {
    return vars.doSplit;
}

reset {
    // 清資料：main.sav 持續消失超過 0.3 秒
    return vars.doReset;
}
