.class Lcom/androidemu/n64/input/o;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/input/l;


# instance fields
.field private a:Landroid/view/InputDevice$MotionRange;

.field private b:Landroid/view/InputDevice$MotionRange;

.field private c:Landroid/util/SparseIntArray;

.field private d:I


# direct methods
.method public constructor <init>(Landroid/view/InputDevice;)V
    .locals 3

    const v2, 0x100008

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/util/SparseIntArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v0, p0, Lcom/androidemu/n64/input/o;->c:Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/view/InputDevice;->getMotionRange(II)Landroid/view/InputDevice$MotionRange;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/o;->a:Landroid/view/InputDevice$MotionRange;

    const/4 v0, 0x1

    invoke-virtual {p1, v0, v2}, Landroid/view/InputDevice;->getMotionRange(II)Landroid/view/InputDevice$MotionRange;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/o;->b:Landroid/view/InputDevice$MotionRange;

    return-void
.end method

.method private a(FF)I
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/o;->a:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getMin()F

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/o;->b:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v1}, Landroid/view/InputDevice$MotionRange;->getRange()F

    move-result v1

    add-float/2addr v0, v1

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/o;->a:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getMax()F

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/o;->b:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v1}, Landroid/view/InputDevice$MotionRange;->getRange()F

    move-result v1

    sub-float/2addr v0, v1

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method private a(IFF)I
    .locals 6

    const/16 v5, 0x50

    const/16 v4, -0x50

    iget-object v0, p0, Lcom/androidemu/n64/input/o;->b:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v0}, Landroid/view/InputDevice$MotionRange;->getRange()F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/androidemu/n64/input/o;->b:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v1}, Landroid/view/InputDevice$MotionRange;->getMin()F

    move-result v1

    add-float/2addr v1, v0

    sub-float v1, p3, v1

    if-nez p1, :cond_1

    iget-object v2, p0, Lcom/androidemu/n64/input/o;->a:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v2}, Landroid/view/InputDevice$MotionRange;->getMin()F

    move-result v2

    add-float/2addr v2, v0

    sub-float v2, p2, v2

    const/high16 v3, 0x42a00000    # 80.0f

    div-float v0, v3, v0

    mul-float/2addr v2, v0

    float-to-int v2, v2

    invoke-static {v2, v4, v5}, Lcom/androidemu/n64/input/o;->a(III)I

    move-result v2

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0, v4, v5}, Lcom/androidemu/n64/input/o;->a(III)I

    move-result v0

    invoke-static {v2}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v1

    invoke-static {v0}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v0

    or-int/2addr v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v2, p0, Lcom/androidemu/n64/input/o;->a:Landroid/view/InputDevice$MotionRange;

    invoke-virtual {v2}, Landroid/view/InputDevice$MotionRange;->getMax()F

    move-result v2

    sub-float/2addr v2, v0

    sub-float v2, p2, v2

    const/high16 v3, 0x40400000    # 3.0f

    div-float v3, v0, v3

    const/4 v0, 0x0

    neg-float v4, v3

    cmpg-float v4, v2, v4

    if-gez v4, :cond_3

    const/16 v0, 0x200

    :cond_2
    :goto_1
    neg-float v2, v3

    cmpg-float v2, v1, v2

    if-gez v2, :cond_4

    or-int/lit16 v0, v0, 0x400

    goto :goto_0

    :cond_3
    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    const/16 v0, 0x100

    goto :goto_1

    :cond_4
    cmpl-float v1, v1, v3

    if-lez v1, :cond_0

    or-int/lit16 v0, v0, 0x800

    goto :goto_0
.end method

.method private static a(III)I
    .locals 0

    if-le p0, p2, :cond_0

    :goto_0
    return p2

    :cond_0
    if-ge p0, p1, :cond_1

    move p2, p1

    goto :goto_0

    :cond_1
    move p2, p0

    goto :goto_0
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/o;->d:I

    return v0
.end method

.method public a(Landroid/view/MotionEvent;)Z
    .locals 8

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    const v3, 0x100008

    if-eq v2, v3, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    and-int/lit16 v3, v2, 0xff

    packed-switch v3, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v4, 0xff00

    and-int/2addr v2, v4

    shr-int/lit8 v2, v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    const/4 v5, 0x6

    if-ne v3, v5, :cond_2

    iget-object v2, p0, Lcom/androidemu/n64/input/o;->c:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v4}, Landroid/util/SparseIntArray;->delete(I)V

    :cond_1
    :goto_1
    :pswitch_1
    iput v0, p0, Lcom/androidemu/n64/input/o;->d:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    move v2, v0

    :goto_2
    if-lt v2, v3, :cond_3

    move v0, v1

    goto :goto_0

    :pswitch_2
    iget-object v2, p0, Lcom/androidemu/n64/input/o;->c:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->clear()V

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v0, v2}, Landroid/view/MotionEvent;->getAxisValue(II)F

    move-result v3

    invoke-virtual {p1, v1, v2}, Landroid/view/MotionEvent;->getAxisValue(II)F

    move-result v2

    invoke-direct {p0, v3, v2}, Lcom/androidemu/n64/input/o;->a(FF)I

    move-result v2

    if-ltz v2, :cond_1

    iget-object v3, p0, Lcom/androidemu/n64/input/o;->c:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v4, v2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_1

    :cond_3
    iget-object v4, p0, Lcom/androidemu/n64/input/o;->c:Landroid/util/SparseIntArray;

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    if-ltz v4, :cond_4

    iget v5, p0, Lcom/androidemu/n64/input/o;->d:I

    invoke-virtual {p1, v0, v2}, Landroid/view/MotionEvent;->getAxisValue(II)F

    move-result v6

    invoke-virtual {p1, v1, v2}, Landroid/view/MotionEvent;->getAxisValue(II)F

    move-result v7

    invoke-direct {p0, v4, v6, v7}, Lcom/androidemu/n64/input/o;->a(IFF)I

    move-result v4

    or-int/2addr v4, v5

    iput v4, p0, Lcom/androidemu/n64/input/o;->d:I

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
