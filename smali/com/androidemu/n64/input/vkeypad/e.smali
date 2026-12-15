.class public Lcom/androidemu/n64/input/vkeypad/e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/input/vkeypad/h;


# instance fields
.field private a:I

.field private b:Lcom/androidemu/n64/input/vkeypad/Control;

.field private c:Lcom/androidemu/n64/input/vkeypad/Control;

.field private d:Lcom/androidemu/n64/input/vkeypad/Control;

.field private e:Lcom/androidemu/n64/input/vkeypad/Control;

.field private f:Lcom/androidemu/n64/input/vkeypad/Control;

.field private g:Lcom/androidemu/n64/input/vkeypad/Control;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/RectF;)V
    .locals 2

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->a:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->b:Lcom/androidemu/n64/input/vkeypad/Control;

    :goto_0
    const/16 v1, 0x11

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/g;->a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->a:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->b:Lcom/androidemu/n64/input/vkeypad/Control;

    :goto_1
    const/16 v1, 0x9

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/g;->a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->a:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    :goto_2
    const/16 v1, 0x12

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/g;->a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->a:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    :goto_3
    const/16 v1, 0xa

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/g;->a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->c:Lcom/androidemu/n64/input/vkeypad/Control;

    const/16 v1, 0x14

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/g;->a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->e:Lcom/androidemu/n64/input/vkeypad/Control;

    const/16 v1, 0x22

    invoke-static {p1, v0, v1}, Lcom/androidemu/n64/input/vkeypad/g;->a(Landroid/graphics/RectF;Lcom/androidemu/n64/input/vkeypad/Control;I)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->f:Lcom/androidemu/n64/input/vkeypad/Control;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->f:Lcom/androidemu/n64/input/vkeypad/Control;

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->g:Lcom/androidemu/n64/input/vkeypad/Control;

    goto :goto_2

    :cond_3
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->g:Lcom/androidemu/n64/input/vkeypad/Control;

    goto :goto_3
.end method

.method public a(Lcom/androidemu/n64/input/vkeypad/d;I)[Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    iput p2, p0, Lcom/androidemu/n64/input/vkeypad/e;->a:I

    invoke-interface {p1}, Lcom/androidemu/n64/input/vkeypad/d;->b()Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->b:Lcom/androidemu/n64/input/vkeypad/Control;

    invoke-interface {p1}, Lcom/androidemu/n64/input/vkeypad/d;->e()Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->c:Lcom/androidemu/n64/input/vkeypad/Control;

    invoke-interface {p1}, Lcom/androidemu/n64/input/vkeypad/d;->c()Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    invoke-interface {p1}, Lcom/androidemu/n64/input/vkeypad/d;->d()Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->e:Lcom/androidemu/n64/input/vkeypad/Control;

    and-int/lit8 v0, p2, 0x1

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    invoke-interface {p1, v0}, Lcom/androidemu/n64/input/vkeypad/d;->a(Z)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->f:Lcom/androidemu/n64/input/vkeypad/Control;

    and-int/lit8 v0, p2, 0x2

    if-nez v0, :cond_1

    move v0, v1

    :goto_1
    invoke-interface {p1, v0}, Lcom/androidemu/n64/input/vkeypad/d;->b(Z)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/e;->g:Lcom/androidemu/n64/input/vkeypad/Control;

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/androidemu/n64/input/vkeypad/Control;

    iget-object v3, p0, Lcom/androidemu/n64/input/vkeypad/e;->b:Lcom/androidemu/n64/input/vkeypad/Control;

    aput-object v3, v0, v2

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/e;->c:Lcom/androidemu/n64/input/vkeypad/Control;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/e;->d:Lcom/androidemu/n64/input/vkeypad/Control;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/e;->e:Lcom/androidemu/n64/input/vkeypad/Control;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/e;->f:Lcom/androidemu/n64/input/vkeypad/Control;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/e;->g:Lcom/androidemu/n64/input/vkeypad/Control;

    aput-object v2, v0, v1

    return-object v0

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1
.end method
