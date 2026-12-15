.class Lcom/androidemu/n64/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/EmulatorSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/EmulatorSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/m;->a:Lcom/androidemu/n64/EmulatorSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/m;->a:Lcom/androidemu/n64/EmulatorSettings;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/a;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/m;->a:Lcom/androidemu/n64/EmulatorSettings;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorSettings;->a(Lcom/androidemu/n64/EmulatorSettings;)V

    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/androidemu/n64/m;->a:Lcom/androidemu/n64/EmulatorSettings;

    const-class v3, Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "controller-no"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/m;->a:Lcom/androidemu/n64/EmulatorSettings;

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/EmulatorSettings;->startActivity(Landroid/content/Intent;)V

    goto :goto_0
.end method
