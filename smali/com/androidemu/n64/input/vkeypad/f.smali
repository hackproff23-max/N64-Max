.class public Lcom/androidemu/n64/input/vkeypad/f;
.super Lcom/androidemu/n64/input/vkeypad/Control;


# instance fields
.field private final d:[I

.field private e:F


# direct methods
.method public constructor <init>([I)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/Control;-><init>()V

    iput-object p1, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    return-void
.end method


# virtual methods
.method protected a(FFF)I
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v0, 0x0

    const/4 v3, 0x0

    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->e:F

    cmpl-float v1, v1, v3

    if-nez v1, :cond_4

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2

    cmpg-float v1, p1, v3

    if-gez v1, :cond_1

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v0, v1, v0

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v0, v0, v4

    goto :goto_0

    :cond_2
    cmpg-float v0, p2, v3

    if-gez v0, :cond_3

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v0, v0, v6

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v0, v0, v5

    goto :goto_0

    :cond_4
    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->e:F

    neg-float v1, v1

    cmpg-float v1, p1, v1

    if-gez v1, :cond_6

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v1, v1, v0

    or-int/2addr v0, v1

    :cond_5
    :goto_1
    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->e:F

    neg-float v1, v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_7

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v1, v1, v6

    or-int/2addr v0, v1

    goto :goto_0

    :cond_6
    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->e:F

    cmpl-float v1, p1, v1

    if-lez v1, :cond_5

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v1, v1, v4

    or-int/2addr v0, v1

    goto :goto_1

    :cond_7
    iget v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->e:F

    cmpl-float v1, p2, v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/f;->d:[I

    aget v1, v1, v5

    or-int/2addr v0, v1

    goto :goto_0
.end method

.method public a(F)V
    .locals 0

    iput p1, p0, Lcom/androidemu/n64/input/vkeypad/f;->e:F

    return-void
.end method
