.class public Lcom/androidemu/n64/input/vkeypad/Control;
.super Ljava/lang/Object;


# instance fields
.field public a:F

.field public b:F

.field protected c:Landroid/graphics/RectF;

.field private d:I

.field private e:I

.field private f:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    return-void
.end method

.method private static c(FFF)F
    .locals 2

    sub-float v0, p0, p1

    sub-float v1, p2, p1

    div-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    return v0
.end method

.method private static native createTexture()I
.end method

.method private static native createVertices(IFFFF)I
.end method

.method private static native drawTexture(II)V
.end method


# virtual methods
.method protected a(FFF)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public a()V
    .locals 0

    return-void
.end method

.method public a(FF)V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iput p1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iput p2, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/Control;->a:F

    add-float/2addr v1, p1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/Control;->b:F

    add-float/2addr v1, p2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->f:Z

    return-void
.end method

.method public a(Landroid/graphics/Bitmap;FF)V
    .locals 2

    const/4 v1, 0x0

    iput p2, p0, Lcom/androidemu/n64/input/vkeypad/Control;->a:F

    iput p3, p0, Lcom/androidemu/n64/input/vkeypad/Control;->b:F

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/androidemu/n64/input/vkeypad/Control;->createTexture()I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->d:I

    const/16 v0, 0xde1

    invoke-static {v0, v1, p1, v1}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    :cond_0
    return-void
.end method

.method public b(FFF)I
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/Control;->c(FFF)F

    move-result v0

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-static {p2, v1, v2}, Lcom/androidemu/n64/input/vkeypad/Control;->c(FFF)F

    move-result v1

    neg-float v1, v1

    invoke-virtual {p0, v0, v1, p3}, Lcom/androidemu/n64/input/vkeypad/Control;->a(FFF)I

    move-result v0

    return v0
.end method

.method public b()V
    .locals 5

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->d:I

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->f:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->f:Z

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->e:I

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-static {v0, v1, v2, v3, v4}, Lcom/androidemu/n64/input/vkeypad/Control;->createVertices(IFFFF)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->e:I

    :cond_1
    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->d:I

    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/Control;->e:I

    invoke-static {v0, v1}, Lcom/androidemu/n64/input/vkeypad/Control;->drawTexture(II)V

    goto :goto_0
.end method

.method public b(FF)Z
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/Control;->c:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    return v0
.end method
