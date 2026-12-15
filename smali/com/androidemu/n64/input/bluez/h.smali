.class Lcom/androidemu/n64/input/bluez/h;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/BluezSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-static {p2}, Lcom/androidemu/n64/input/bluez/a;->a(Landroid/content/Intent;)I

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Lcom/androidemu/n64/input/bluez/BluezSettings;)I

    move-result v1

    if-eq v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.hexad.bluezime.config"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "drivernames"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const-string v0, "driverdisplaynames"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v5, v1

    move v4, v2

    :goto_1
    if-lt v4, v5, :cond_3

    :goto_2
    if-nez v2, :cond_2

    const-string v2, "wiimote"

    invoke-static {v1, v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "Wiimote (beta)"

    invoke-static {v0, v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :cond_2
    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setEnabled(Z)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v1

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    aget-object v6, v1, v4

    const-string v7, "wiimote"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v2, v3

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    const-string v1, "com.hexad.bluezime.currentstate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "connected"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->c(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->d(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    goto :goto_0

    :cond_7
    const-string v1, "com.hexad.bluezime.connected"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->c(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    goto/16 :goto_0

    :cond_8
    const-string v1, "com.hexad.bluezime.disconnected"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->d(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    goto/16 :goto_0

    :cond_9
    const-string v1, "com.hexad.bluezime.connecting"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->e(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/CheckBoxPreference;

    move-result-object v0

    const v1, 0x7f060033

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    goto/16 :goto_0

    :cond_a
    const-string v1, "com.hexad.bluezime.error"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->d(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    const-string v0, "message"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    iget-object v4, p0, Lcom/androidemu/n64/input/bluez/h;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const v5, 0x7f060038

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    invoke-virtual {v4, v5, v3}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0
.end method
