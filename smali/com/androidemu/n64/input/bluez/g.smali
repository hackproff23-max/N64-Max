.class Lcom/androidemu/n64/input/bluez/g;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/f;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/f;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/g;->a:Lcom/androidemu/n64/input/bluez/f;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    invoke-static {p2}, Lcom/androidemu/n64/input/bluez/a;->a(Landroid/content/Intent;)I

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/g;->a:Lcom/androidemu/n64/input/bluez/f;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/f;->a(Lcom/androidemu/n64/input/bluez/f;)Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

    move-result-object v1

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->a(Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;)I

    move-result v1

    if-eq v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "com.hexad.bluezime.keypress"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "key"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/g;->a:Lcom/androidemu/n64/input/bluez/f;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/f;->a(Lcom/androidemu/n64/input/bluez/f;I)V

    goto :goto_0
.end method
