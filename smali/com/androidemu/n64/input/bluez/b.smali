.class Lcom/androidemu/n64/input/bluez/b;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/a;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/a;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/b;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    invoke-static {p2}, Lcom/androidemu/n64/input/bluez/a;->a(Landroid/content/Intent;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/b;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.hexad.bluezime.currentstate"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v1, "connected"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/b;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;I)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/b;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/a;->b(Lcom/androidemu/n64/input/bluez/a;I)V

    goto :goto_0

    :cond_3
    const-string v2, "com.hexad.bluezime.connected"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/b;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;I)V

    goto :goto_0

    :cond_4
    const-string v2, "com.hexad.bluezime.disconnected"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/b;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/a;->b(Lcom/androidemu/n64/input/bluez/a;I)V

    goto :goto_0
.end method
