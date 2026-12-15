.class Lcom/androidemu/n64/input/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/input/l;


# instance fields
.field private a:I


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static b(Landroid/view/MotionEvent;)F
    .locals 3

    const/4 v2, 0x0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    cmpl-float v1, v0, v2

    if-nez v1, :cond_0

    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    :cond_0
    cmpl-float v1, v0, v2

    if-nez v1, :cond_1

    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    :cond_1
    return v0
.end method

.method private static c(Landroid/view/MotionEvent;)F
    .locals 3

    const/4 v2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    cmpl-float v1, v0, v2

    if-nez v1, :cond_0

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    :cond_0
    cmpl-float v1, v0, v2

    if-nez v1, :cond_1

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    :cond_1
    return v0
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/c;->a:I

    return v0
.end method

.method public a(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lcom/androidemu/n64/input/c;->b(Landroid/view/MotionEvent;)F

    move-result v0

    const/high16 v1, 0x42a00000    # 80.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {p1}, Lcom/androidemu/n64/input/c;->c(Landroid/view/MotionEvent;)F

    move-result v1

    const/high16 v2, -0x3d600000    # -80.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-static {v0}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v0

    invoke-static {v1}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v1

    or-int/2addr v0, v1

    iput v0, p0, Lcom/androidemu/n64/input/c;->a:I

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
