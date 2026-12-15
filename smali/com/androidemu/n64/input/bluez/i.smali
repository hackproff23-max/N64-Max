.class Lcom/androidemu/n64/input/bluez/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/BluezSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 5

    const/4 v1, 0x1

    const/4 v0, 0x0

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->f(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v2

    invoke-virtual {v2}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v3}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v3

    invoke-virtual {v3}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const v2, 0x7f060039

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :goto_0
    return v0

    :cond_0
    if-nez v3, :cond_1

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const v2, 0x7f06003a

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-virtual {v3, v2, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0, v2, v3}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    move v0, v1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/i;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const-string v3, "com.hexad.bluezime.disconnect"

    invoke-static {v2, v3}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1
.end method
