.class public Lcom/androidemu/n64/input/vkeypad/g;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V
    .locals 4

    const/high16 v3, 0x40000000    # 2.0f

    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Landroid/graphics/RectF;->left:F

    move v1, v0

    :goto_0
    and-int/lit8 v0, p2, 0x8

    if-eqz v0, :cond_2

    iget v0, p0, Landroid/graphics/RectF;->top:F

    :goto_1
    invoke-virtual {p1, v1, v0}, Lcom/androidemu/n64/input/vkeypad/Control;->a(FF)V

    return-void

    :cond_0
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_1

    iget v0, p0, Landroid/graphics/RectF;->right:F

    iget v1, p1, Lcom/androidemu/n64/input/vkeypad/Control;->a:F

    sub-float/2addr v0, v1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget v1, p1, Lcom/androidemu/n64/input/vkeypad/Control;->a:F

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    move v1, v0

    goto :goto_0

    :cond_2
    and-int/lit8 v0, p2, 0x10

    if-eqz v0, :cond_3

    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    iget v2, p1, Lcom/androidemu/n64/input/vkeypad/Control;->b:F

    sub-float/2addr v0, v2

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v2, p1, Lcom/androidemu/n64/input/vkeypad/Control;->b:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    goto :goto_1
.end method
