.class public Lcom/androidemu/n64/input/vkeypad/b;
.super Lcom/androidemu/n64/input/vkeypad/Control;


# instance fields
.field private d:Lcom/androidemu/n64/input/vkeypad/Control;


# direct methods
.method public constructor <init>(Lcom/androidemu/n64/input/vkeypad/Control;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/Control;-><init>()V

    iput-object p1, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    return-void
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

.method private static c(FFF)F
    .locals 1

    cmpl-float v0, p0, p2

    if-lez v0, :cond_0

    :goto_0
    return p2

    :cond_0
    cmpg-float v0, p0, p1

    if-gez v0, :cond_1

    move p2, p1

    goto :goto_0

    :cond_1
    move p2, p0

    goto :goto_0
.end method

.method private c()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/b;->c:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/b;->c:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/androidemu/n64/input/vkeypad/b;->c(FF)V

    return-void
.end method

.method private c(FF)V
    .locals 6

    const/high16 v2, 0x40000000    # 2.0f

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    iget v0, v0, Lcom/androidemu/n64/input/vkeypad/Control;->a:F

    div-float/2addr v0, v2

    sub-float v0, p1, v0

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    iget v1, v1, Lcom/androidemu/n64/input/vkeypad/Control;->b:F

    div-float/2addr v1, v2

    sub-float v1, p2, v1

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    iget-object v3, p0, Lcom/androidemu/n64/input/vkeypad/b;->c:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lcom/androidemu/n64/input/vkeypad/b;->c:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    iget v5, v5, Lcom/androidemu/n64/input/vkeypad/Control;->a:F

    sub-float/2addr v4, v5

    invoke-static {v0, v3, v4}, Lcom/androidemu/n64/input/vkeypad/b;->c(FFF)F

    move-result v0

    iget-object v3, p0, Lcom/androidemu/n64/input/vkeypad/b;->c:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/androidemu/n64/input/vkeypad/b;->c:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    iget v5, v5, Lcom/androidemu/n64/input/vkeypad/Control;->b:F

    sub-float/2addr v4, v5

    invoke-static {v1, v3, v4}, Lcom/androidemu/n64/input/vkeypad/b;->c(FFF)F

    move-result v1

    invoke-virtual {v2, v0, v1}, Lcom/androidemu/n64/input/vkeypad/Control;->a(FF)V

    return-void
.end method


# virtual methods
.method protected a(FFF)I
    .locals 4

    const/16 v3, 0x50

    const/16 v2, -0x50

    const/high16 v1, 0x42c30000    # 97.5f

    mul-float v0, p1, v1

    float-to-int v0, v0

    invoke-static {v0, v2, v3}, Lcom/androidemu/n64/input/vkeypad/b;->a(III)I

    move-result v0

    mul-float/2addr v1, p2

    float-to-int v1, v1

    invoke-static {v1, v2, v3}, Lcom/androidemu/n64/input/vkeypad/b;->a(III)I

    move-result v1

    invoke-static {v0}, Lcom/androidemu/n64/Emulator;->a(I)I

    move-result v0

    invoke-static {v1}, Lcom/androidemu/n64/Emulator;->b(I)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public a()V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/b;->c()V

    return-void
.end method

.method public a(FF)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/androidemu/n64/input/vkeypad/Control;->a(FF)V

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/b;->c()V

    return-void
.end method

.method public b(FFF)I
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/androidemu/n64/input/vkeypad/b;->c(FF)V

    invoke-super {p0, p1, p2, p3}, Lcom/androidemu/n64/input/vkeypad/Control;->b(FFF)I

    move-result v0

    return v0
.end method

.method public b()V
    .locals 1

    invoke-super {p0}, Lcom/androidemu/n64/input/vkeypad/Control;->b()V

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/b;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    invoke-virtual {v0}, Lcom/androidemu/n64/input/vkeypad/Control;->b()V

    return-void
.end method
