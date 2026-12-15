.class Lcom/androidemu/n64/input/k;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnGenericMotionListener;


# instance fields
.field private a:Lcom/androidemu/n64/input/b;

.field private b:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/androidemu/n64/input/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/androidemu/n64/input/k;->a:Lcom/androidemu/n64/input/b;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    return-void
.end method

.method private static a(Landroid/view/InputDevice;I)Lcom/androidemu/n64/input/l;
    .locals 1

    if-eqz p0, :cond_1

    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_0

    new-instance v0, Lcom/androidemu/n64/input/c;

    invoke-direct {v0}, Lcom/androidemu/n64/input/c;-><init>()V

    :goto_0
    return-object v0

    :cond_0
    const v0, 0x100008

    if-ne p1, v0, :cond_1

    new-instance v0, Lcom/androidemu/n64/input/o;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/o;-><init>(Landroid/view/InputDevice;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public final a()I
    .locals 4

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    if-nez v1, :cond_0

    :goto_0
    return v0

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    move v2, v0

    move v1, v0

    :goto_1
    if-lt v2, v3, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/l;

    invoke-interface {v0}, Lcom/androidemu/n64/input/l;->a()I

    move-result v0

    or-int/2addr v1, v0

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1
.end method

.method public onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v3

    const/4 v0, 0x0

    iget-object v4, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    if-eqz v4, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/l;

    :cond_0
    if-nez v0, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSource()I

    move-result v4

    invoke-static {v0, v4}, Lcom/androidemu/n64/input/k;->a(Landroid/view/InputDevice;I)Lcom/androidemu/n64/input/l;

    move-result-object v0

    if-nez v0, :cond_1

    move v0, v1

    :goto_0
    return v0

    :cond_1
    iget-object v4, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    if-nez v4, :cond_2

    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4, v2}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v4, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    :cond_2
    iget-object v4, p0, Lcom/androidemu/n64/input/k;->b:Landroid/util/SparseArray;

    invoke-virtual {v4, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_3
    invoke-interface {v0, p2}, Lcom/androidemu/n64/input/l;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/androidemu/n64/input/k;->a:Lcom/androidemu/n64/input/b;

    invoke-interface {v0, v1}, Lcom/androidemu/n64/input/b;->a(I)V

    :cond_4
    move v0, v2

    goto :goto_0
.end method
