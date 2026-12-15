.class Lcom/androidemu/n64/input/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/h;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/h;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/i;->a:Lcom/androidemu/n64/input/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/androidemu/n64/input/i;->a:Lcom/androidemu/n64/input/h;

    invoke-static {v0}, Lcom/androidemu/n64/input/h;->a(Lcom/androidemu/n64/input/h;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_1

    shr-int/lit8 v0, v2, 0xe

    and-int/lit8 v1, v0, 0x3

    iget-object v0, p0, Lcom/androidemu/n64/input/i;->a:Lcom/androidemu/n64/input/h;

    invoke-static {v0}, Lcom/androidemu/n64/input/h;->b(Lcom/androidemu/n64/input/h;)[I

    move-result-object v0

    aget v0, v0, v1

    const v3, -0xc001

    and-int/2addr v2, v3

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    :goto_1
    iget-object v2, p0, Lcom/androidemu/n64/input/i;->a:Lcom/androidemu/n64/input/h;

    invoke-static {v2}, Lcom/androidemu/n64/input/h;->b(Lcom/androidemu/n64/input/h;)[I

    move-result-object v2

    aget v2, v2, v1

    if-eq v2, v0, :cond_1

    iget-object v2, p0, Lcom/androidemu/n64/input/i;->a:Lcom/androidemu/n64/input/h;

    invoke-static {v2}, Lcom/androidemu/n64/input/h;->b(Lcom/androidemu/n64/input/h;)[I

    move-result-object v2

    aput v0, v2, v1

    iget-object v0, p0, Lcom/androidemu/n64/input/i;->a:Lcom/androidemu/n64/input/h;

    iget-object v0, v0, Lcom/androidemu/n64/input/h;->b:Lcom/androidemu/n64/input/b;

    invoke-interface {v0, v1}, Lcom/androidemu/n64/input/b;->a(I)V

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_0
    or-int/2addr v0, v2

    goto :goto_1

    :pswitch_1
    xor-int/lit8 v2, v2, -0x1

    and-int/2addr v0, v2

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
