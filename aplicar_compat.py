import sys
def rd(p):
    with open(p, encoding="utf-8") as f: return f.read()
def wr(p, s):
    with open(p, "w", encoding="utf-8", newline="\n") as f: f.write(s)
def must(s, old, new, nome):
    if old not in s:
        sys.exit("ERRO: trecho nao encontrado em %s: %r" % (nome, old[:60]))
    return s.replace(old, new)

y = rd("apktool.yml")
y = must(y, "targetSdkVersion: 12", "targetSdkVersion: 28", "apktool.yml")
wr("apktool.yml", y)

m = rd("AndroidManifest.xml")
m = must(m, 'android.hardware.touchscreen" android:required="true"', 'android.hardware.touchscreen" android:required="false"', "manifest")
m = must(m, '    <uses-permission android:name="android.permission.BLUETOOTH"/>',
 '    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>\n    <uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>\n    <uses-permission android:name="android.permission.BLUETOOTH"/>', "manifest")
m = must(m, 'android:label="@string/app_name">', 'android:label="@string/app_name" android:requestLegacyExternalStorage="true">', "manifest")
cc = "keyboardHidden|orientation|screenSize|smallestScreenSize|screenLayout|keyboard|navigation|uiMode"
m = m.replace('android:configChanges="keyboardHidden|orientation"', 'android:configChanges="%s"' % cc)
m = must(m, 'android:name=".MainActivity">', 'android:exported="true" android:name=".MainActivity">', "manifest")
m = must(m, '<activity-alias android:label', '<activity-alias android:exported="true" android:label', "manifest")
m = must(m, 'android:name=".EmulatorActivity"', 'android:exported="true" android:name=".EmulatorActivity"', "manifest")
wr("AndroidManifest.xml", m)

NOVO = r'''.method private a(Landroid/content/Intent;)V
    .locals 8

    const v6, 0x7f060001

    const/4 v5, 0x0

    const-string v0, "com.androidemu.actions.FOREGROUND"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v6}, Lcom/androidemu/n64/EmulatorService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/androidemu/n64/EmulatorActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v4, v1, :cond_flags0

    const/high16 v7, 0x4000000

    goto :goto_pi

    :cond_flags0
    const/4 v7, 0x0

    :goto_pi
    invoke-static {p0, v5, v2, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    const/high16 v3, 0x7f060000

    invoke-virtual {p0, v3}, Lcom/androidemu/n64/EmulatorService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    const/16 v1, 0x1a

    if-lt v4, v1, :cond_old

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v5, "n64oid"

    const/4 v7, 0x2

    invoke-direct {v1, v5, v3, v7}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v5, "notification"

    invoke-virtual {p0, v5}, Lcom/androidemu/n64/EmulatorService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    invoke-virtual {v5, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v1, Landroid/app/Notification$Builder;

    const-string v5, "n64oid"

    invoke-direct {v1, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_build

    :cond_old
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    :goto_build
    const v5, 0x7f020003

    invoke-virtual {v1, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v6, v1}, Lcom/androidemu/n64/EmulatorService;->startForeground(ILandroid/app/Notification;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "com.androidemu.actions.BACKGROUND"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorService;->stopForeground(Z)V

    goto :goto_0
.end method
'''
p = "smali/com/androidemu/n64/EmulatorService.smali"
s = rd(p)
i = s.index(".method private a(Landroid/content/Intent;)V")
j = s.index(".end method", i) + len(".end method\n")
wr(p, s[:i] + NOVO + s[j:])

p = "smali/com/androidemu/n64/MainActivity.smali"
s = rd(p)
s = must(s, ".method protected onCreate(Landroid/os/Bundle;)V\n    .locals 2", ".method protected onCreate(Landroid/os/Bundle;)V\n    .locals 3", "MainActivity")
PERM = r'''    iput-boolean v0, p0, Lcom/androidemu/n64/MainActivity;->c:Z

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_noperm

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_noperm
    return-void
.end method

.method public onCreateContextMenu('''
s = must(s, "    iput-boolean v0, p0, Lcom/androidemu/n64/MainActivity;->c:Z\n\n    return-void\n.end method\n\n.method public onCreateContextMenu(", PERM, "MainActivity")
wr(p, s)
print("OK")
