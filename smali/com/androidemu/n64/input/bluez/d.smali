.class Lcom/androidemu/n64/input/bluez/d;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/a;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/a;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    const/16 v4, 0x64

    const/4 v5, 0x0

    invoke-static {p2}, Lcom/androidemu/n64/input/bluez/a;->a(Landroid/content/Intent;)I

    move-result v2

    if-ltz v2, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v0

    array-length v0, v0

    if-lt v2, v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v0

    aget-object v0, v0, v2

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v1

    aget-object v1, v1, v2

    iget v1, v1, Lcom/androidemu/n64/input/bluez/e;->a:I

    const-string v3, "com.hexad.bluezime.directionalchange"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v0, "value"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v3, "direction"

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    move v0, v1

    :goto_1
    move v1, v0

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v0

    aget-object v0, v0, v2

    iget v0, v0, Lcom/androidemu/n64/input/bluez/e;->a:I

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v0

    aget-object v0, v0, v2

    iput v1, v0, Lcom/androidemu/n64/input/bluez/e;->a:I

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/a;->b(Lcom/androidemu/n64/input/bluez/a;)Lcom/androidemu/n64/input/b;

    move-result-object v0

    invoke-interface {v0, v2}, Lcom/androidemu/n64/input/b;->a(I)V

    goto :goto_0

    :pswitch_0
    const v3, -0xff0001

    and-int/2addr v1, v3

    mul-int/lit8 v0, v0, 0x50

    div-int/lit16 v0, v0, 0x80

    invoke-static {v0}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v0

    or-int/2addr v1, v0

    goto :goto_2

    :pswitch_1
    const v3, 0xffffff

    and-int/2addr v1, v3

    neg-int v0, v0

    mul-int/lit8 v0, v0, 0x50

    div-int/lit16 v0, v0, 0x80

    invoke-static {v0}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v0

    or-int/2addr v0, v1

    goto :goto_1

    :cond_3
    const-string v3, "com.hexad.bluezime.keypress"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "action"

    invoke-virtual {p2, v0, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "key"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iget-object v4, p0, Lcom/androidemu/n64/input/bluez/d;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v4}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v4

    aget-object v4, v4, v2

    iget-object v4, v4, Lcom/androidemu/n64/input/bluez/e;->b:Landroid/util/SparseArray;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    packed-switch v3, :pswitch_data_1

    goto :goto_2

    :pswitch_2
    or-int/2addr v1, v0

    goto :goto_2

    :pswitch_3
    xor-int/lit8 v0, v0, -0x1

    and-int/2addr v1, v0

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
