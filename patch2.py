import sys
def rd(p):
    with open(p, encoding="utf-8") as f: return f.read()
def wr(p, s):
    with open(p, "w", encoding="utf-8", newline="\n") as f: f.write(s)

m = rd("AndroidManifest.xml")
a = '    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>'
if a not in m: sys.exit("ERRO manifest")
if "MANAGE_EXTERNAL_STORAGE" not in m:
    m = m.replace(a, a + '\n    <uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE"/>')
wr("AndroidManifest.xml", m)

p = "smali/com/androidemu/n64/MainActivity.smali"
s = rd(p)
old = "    :cond_noperm\n    return-void"
if old not in s: sys.exit("ERRO MainActivity (rode o aplicar_compat.py antes)")
NEW = r'''    :cond_noperm
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_nomgr

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v0, :cond_nomgr

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "package:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_nomgr
    return-void'''
wr(p, s.replace(old, NEW, 1))
print("OK")
