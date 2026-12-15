.class Lcom/androidemu/n64/i;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/input/b;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/EmulatorActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/EmulatorActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/i;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/androidemu/n64/i;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v1}, Lcom/androidemu/n64/EmulatorActivity;->a(Lcom/androidemu/n64/EmulatorActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/i;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Lcom/androidemu/n64/Emulator;->setKeyStates(II)V

    return-void

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/a;

    invoke-virtual {v0, p1}, Lcom/androidemu/n64/input/a;->b(I)I

    move-result v0

    or-int/2addr v0, v1

    move v1, v0

    goto :goto_0
.end method

.method public b(I)V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/i;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0, p1}, Lcom/androidemu/n64/EmulatorActivity;->a(Lcom/androidemu/n64/EmulatorActivity;I)V

    return-void
.end method
