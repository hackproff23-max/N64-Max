.class Lcom/androidemu/n64/input/vkeypad/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/vkeypad/VKeypad;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/vkeypad/VKeypad;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Lcom/androidemu/n64/input/vkeypad/VKeypad;)[Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v2, v0, 0xff

    packed-switch v2, :pswitch_data_0

    move v0, v1

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v3

    move v2, v1

    :goto_1
    if-lt v2, v3, :cond_2

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    :cond_1
    :goto_2
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    move v2, v1

    :goto_3
    if-lt v2, v3, :cond_4

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0, v1}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Lcom/androidemu/n64/input/vkeypad/VKeypad;I)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/vkeypad/Control;

    invoke-virtual {v0}, Lcom/androidemu/n64/input/vkeypad/Control;->a()V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :pswitch_2
    const v3, 0xff00

    and-int/2addr v0, v3

    shr-int/lit8 v0, v0, 0x8

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    const/4 v4, 0x6

    if-eq v2, v4, :cond_3

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-static {v2, v4, v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Lcom/androidemu/n64/input/vkeypad/VKeypad;FF)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v2}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/vkeypad/Control;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/androidemu/n64/input/vkeypad/Control;->a()V

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->delete(I)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/j;->a:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-static {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/vkeypad/Control;

    if-eqz v0, :cond_5

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getSize(I)F

    move-result v6

    invoke-virtual {v0, v4, v5, v6}, Lcom/androidemu/n64/input/vkeypad/Control;->b(FFF)I

    move-result v0

    or-int/2addr v0, v1

    :goto_4
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move v1, v0

    goto/16 :goto_3

    :cond_5
    move v0, v1

    goto :goto_4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method
