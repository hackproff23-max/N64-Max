.class Lcom/androidemu/n64/input/bluez/l;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/BluezSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/l;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/l;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    const-class v2, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "controller-no"

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/l;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-static {v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Lcom/androidemu/n64/input/bluez/BluezSettings;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/l;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-virtual {v1, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0
.end method
