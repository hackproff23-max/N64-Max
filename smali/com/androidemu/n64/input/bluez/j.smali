.class Lcom/androidemu/n64/input/bluez/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/BluezSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/j;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    const-string v0, "<scan>"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/j;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const-class v2, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/j;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/j;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->f(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;

    move-result-object v0

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p2}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    goto :goto_0
.end method
