.class public Lcom/androidemu/n64/input/vkeypad/VKeypad;
.super Lcom/androidemu/n64/input/a;


# instance fields
.field private c:Landroid/view/View;

.field private d:I

.field private e:[Lcom/androidemu/n64/input/vkeypad/Control;

.field private f:Landroid/util/SparseArray;

.field private g:Lcom/androidemu/n64/input/vkeypad/h;

.field private h:Landroid/os/Vibrator;

.field private i:Z

.field private j:Z

.field private k:F

.field private l:Landroid/view/View$OnTouchListener;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/androidemu/n64/input/b;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/androidemu/n64/input/a;-><init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V

    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->f:Landroid/util/SparseArray;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->i:Z

    new-instance v0, Lcom/androidemu/n64/input/vkeypad/j;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/vkeypad/j;-><init>(Lcom/androidemu/n64/input/vkeypad/VKeypad;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->l:Landroid/view/View$OnTouchListener;

    iput-object p1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->c:Landroid/view/View;

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->c:Landroid/view/View;

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->l:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private a(Landroid/content/SharedPreferences;)I
    .locals 2

    const-string v0, "vkeypadLayout"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "top_bottom"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const-string v1, "bottom_top"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const-string v1, "top_top"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private a(FF)Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->e:[Lcom/androidemu/n64/input/vkeypad/Control;

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    const/4 v0, 0x0

    :cond_0
    return-object v0

    :cond_1
    aget-object v0, v2, v1

    invoke-virtual {v0, p1, p2}, Lcom/androidemu/n64/input/vkeypad/Control;->b(FF)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/vkeypad/VKeypad;FF)Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(FF)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/vkeypad/VKeypad;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->c(I)V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/vkeypad/VKeypad;)[Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->e:[Lcom/androidemu/n64/input/vkeypad/Control;

    return-object v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/vkeypad/VKeypad;)Landroid/util/SparseArray;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->f:Landroid/util/SparseArray;

    return-object v0
.end method

.method private static b(Landroid/content/SharedPreferences;)Lcom/androidemu/n64/input/vkeypad/h;
    .locals 2

    const-string v0, "vkeypadScheme"

    const-string v1, "analog"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "digital"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/androidemu/n64/input/vkeypad/e;

    invoke-direct {v0}, Lcom/androidemu/n64/input/vkeypad/e;-><init>()V

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/androidemu/n64/input/vkeypad/a;

    invoke-direct {v0}, Lcom/androidemu/n64/input/vkeypad/a;-><init>()V

    goto :goto_0
.end method

.method private static b(II)Z
    .locals 2

    const v0, 0xffff

    and-int/2addr v0, p1

    xor-int v1, p0, v0

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private c(I)V
    .locals 3

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->d:I

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->h:Landroid/os/Vibrator;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->i:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->d:I

    invoke-static {v0, p1}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(II)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->h:Landroid/os/Vibrator;

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    :cond_1
    iput p1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->d:I

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b:Lcom/androidemu/n64/input/b;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/androidemu/n64/input/b;->a(I)V

    goto :goto_0
.end method

.method private native endDrawing()V
.end method

.method private native resize(II)V
.end method

.method private native setup()V
.end method

.method private native startDrawing(F)V
.end method


# virtual methods
.method public a(II)V
    .locals 5

    const v4, 0x40333333    # 2.8f

    const/4 v3, 0x0

    invoke-direct {p0, p1, p2}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->resize(II)V

    new-instance v0, Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-boolean v1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->j:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v3, v1, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr v2, v3

    cmpl-float v2, v2, v4

    if-lez v2, :cond_0

    iget v1, v1, Landroid/util/DisplayMetrics;->ydpi:F

    mul-float/2addr v1, v4

    const/high16 v2, 0x43a00000    # 320.0f

    cmpl-float v2, v1, v2

    if-ltz v2, :cond_0

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v1, v2, v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->g:Lcom/androidemu/n64/input/vkeypad/h;

    invoke-interface {v1, v0}, Lcom/androidemu/n64/input/vkeypad/h;->a(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->i:Z

    return-void
.end method

.method public b(I)I
    .locals 1

    if-nez p1, :cond_0

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->d:I

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->c:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public d()V
    .locals 4

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->k:F

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->startDrawing(F)V

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->e:[Lcom/androidemu/n64/input/vkeypad/Control;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-lt v0, v2, :cond_0

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->endDrawing()V

    return-void

    :cond_0
    aget-object v3, v1, v0

    invoke-virtual {v3}, Lcom/androidemu/n64/input/vkeypad/Control;->b()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public e()V
    .locals 4

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->setup()V

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v0, "alwaysAtCorners"

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->j:Z

    const-string v0, "vkeypadTransparency"

    const/16 v2, 0x32

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->k:F

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->k:F

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v2

    const/high16 v2, 0x41200000    # 10.0f

    add-float/2addr v0, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    iput v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->k:F

    const-string v0, "enableVibrator"

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->h:Landroid/os/Vibrator;

    :cond_0
    :goto_0
    invoke-static {v1}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->b(Landroid/content/SharedPreferences;)Lcom/androidemu/n64/input/vkeypad/h;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->g:Lcom/androidemu/n64/input/vkeypad/h;

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->g:Lcom/androidemu/n64/input/vkeypad/h;

    new-instance v2, Lcom/androidemu/n64/input/vkeypad/k;

    iget-object v3, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/androidemu/n64/input/vkeypad/k;-><init>(Landroid/content/res/Resources;Landroid/content/SharedPreferences;)V

    invoke-direct {p0, v1}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Landroid/content/SharedPreferences;)I

    move-result v1

    invoke-interface {v0, v2, v1}, Lcom/androidemu/n64/input/vkeypad/h;->a(Lcom/androidemu/n64/input/vkeypad/d;I)[Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->e:[Lcom/androidemu/n64/input/vkeypad/Control;

    return-void

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->h:Landroid/os/Vibrator;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a:Landroid/content/Context;

    const-string v2, "vibrator"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lcom/androidemu/n64/input/vkeypad/VKeypad;->h:Landroid/os/Vibrator;

    goto :goto_0
.end method
