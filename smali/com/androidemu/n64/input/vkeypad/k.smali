.class Lcom/androidemu/n64/input/vkeypad/k;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/input/vkeypad/d;


# static fields
.field private static final a:[I

.field private static final b:[I

.field private static final c:[I

.field private static final d:[F


# instance fields
.field private e:Landroid/content/res/Resources;

.field private f:Landroid/content/SharedPreferences;

.field private g:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x4

    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/androidemu/n64/input/vkeypad/k;->a:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/androidemu/n64/input/vkeypad/k;->b:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/androidemu/n64/input/vkeypad/k;->c:[I

    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_3

    sput-object v0, Lcom/androidemu/n64/input/vkeypad/k;->d:[F

    return-void

    :array_0
    .array-data 4
        0x2
        0x1
        0x8
        0x4
    .end array-data

    :array_1
    .array-data 4
        0x200
        0x100
        0x800
        0x400
    .end array-data

    :array_2
    .array-data 4
        0x40
        0x80
    .end array-data

    :array_3
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3e0f5c29    # 0.14f
        0x3e2ab368    # 0.1667f
        0x3e4ccccd    # 0.2f
        0x3e800000    # 0.25f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/res/Resources;Landroid/content/SharedPreferences;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/androidemu/n64/input/vkeypad/k;->e:Landroid/content/res/Resources;

    iput-object p2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    invoke-static {p2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Landroid/content/SharedPreferences;)F

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/input/vkeypad/k;->g:F

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/k;->g:F

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    # HD buttons: PNGs sao 4x maiores, divide a escala para manter o tamanho na tela
    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/androidemu/n64/input/vkeypad/k;->g:F

    return-void
.end method

.method private static a(Landroid/content/SharedPreferences;)F
    .locals 2

    const-string v0, "vkeypadSize"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "small"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    return v0

    :cond_0
    const-string v1, "large"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x3faaaa8f

    goto :goto_0

    :cond_1
    const v0, 0x3f99999a    # 1.2f

    goto :goto_0
.end method

.method private a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 4

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    iput-boolean p3, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/k;->e:Landroid/content/res/Resources;

    invoke-static {v1, p2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/androidemu/n64/input/vkeypad/k;->g:F

    mul-float/2addr v2, v3

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float v0, v0

    iget v3, p0, Lcom/androidemu/n64/input/vkeypad/k;->g:F

    mul-float/2addr v0, v3

    invoke-virtual {p1, v1, v2, v0}, Lcom/androidemu/n64/input/vkeypad/Control;->a(Landroid/graphics/Bitmap;FF)V

    return-object p1
.end method


# virtual methods
.method public a()Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v1, "hideAnalogStick"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    new-instance v1, Lcom/androidemu/n64/input/vkeypad/Control;

    invoke-direct {v1}, Lcom/androidemu/n64/input/vkeypad/Control;-><init>()V

    const v2, 0x7f020002

    invoke-direct {p0, v1, v2, v0}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    new-instance v2, Lcom/androidemu/n64/input/vkeypad/b;

    invoke-direct {v2, v1}, Lcom/androidemu/n64/input/vkeypad/b;-><init>(Lcom/androidemu/n64/input/vkeypad/Control;)V

    const v1, 0x7f020001

    invoke-direct {p0, v2, v1, v0}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0
.end method

.method public a(Z)Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    new-instance v1, Lcom/androidemu/n64/input/vkeypad/c;

    const/16 v0, 0x2000

    invoke-direct {v1, v0}, Lcom/androidemu/n64/input/vkeypad/c;-><init>(I)V

    if-eqz p1, :cond_0

    const v0, 0x7f02000a

    :goto_0
    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v3, "hideTriggers"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v1, v0, v2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0

    :cond_0
    const v0, 0x7f020009

    goto :goto_0
.end method

.method public b()Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 6

    const/4 v0, 0x4

    const/4 v1, 0x0

    new-instance v3, Lcom/androidemu/n64/input/vkeypad/f;

    sget-object v2, Lcom/androidemu/n64/input/vkeypad/k;->a:[I

    invoke-direct {v3, v2}, Lcom/androidemu/n64/input/vkeypad/f;-><init>([I)V

    const/4 v2, 0x0

    iget-object v4, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v5, "dpad4Way"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v4, "dpadDeadZone"

    const/4 v5, 0x2

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-gez v2, :cond_1

    move v0, v1

    :cond_0
    :goto_0
    sget-object v2, Lcom/androidemu/n64/input/vkeypad/k;->d:[F

    aget v0, v2, v0

    :goto_1
    invoke-virtual {v3, v0}, Lcom/androidemu/n64/input/vkeypad/f;->a(F)V

    const v0, 0x7f020005

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v4, "hideDpad"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {p0, v3, v0, v1}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0

    :cond_1
    if-gt v2, v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1
.end method

.method public b(Z)Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    new-instance v1, Lcom/androidemu/n64/input/vkeypad/c;

    const/16 v0, 0x1000

    invoke-direct {v1, v0}, Lcom/androidemu/n64/input/vkeypad/c;-><init>(I)V

    if-eqz p1, :cond_0

    const v0, 0x7f02000c

    :goto_0
    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v3, "hideTriggers"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v1, v0, v2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0

    :cond_0
    const v0, 0x7f02000b

    goto :goto_0
.end method

.method public c()Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    const/4 v4, 0x0

    new-instance v0, Lcom/androidemu/n64/input/vkeypad/i;

    sget-object v1, Lcom/androidemu/n64/input/vkeypad/k;->c:[I

    invoke-direct {v0, v1}, Lcom/androidemu/n64/input/vkeypad/i;-><init>([I)V

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v2, "inBetweenPress"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/vkeypad/i;->a(Z)V

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v2, "pointSizePress"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v2, "pointSizePressThreshold"

    const/4 v3, 0x7

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    const v2, 0x3c23d70a    # 0.01f

    sub-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/vkeypad/i;->a(F)V

    :cond_0
    const/high16 v1, 0x7f020000

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v3, "hideABButtons"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0
.end method

.method public c(Z)Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    new-instance v1, Lcom/androidemu/n64/input/vkeypad/c;

    const/16 v0, 0x20

    invoke-direct {v1, v0}, Lcom/androidemu/n64/input/vkeypad/c;-><init>(I)V

    if-eqz p1, :cond_0

    const v0, 0x7f02000e

    :goto_0
    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v3, "hideTriggers"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v1, v0, v2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0

    :cond_0
    const v0, 0x7f02000d

    goto :goto_0
.end method

.method public d()Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    new-instance v0, Lcom/androidemu/n64/input/vkeypad/f;

    sget-object v1, Lcom/androidemu/n64/input/vkeypad/k;->b:[I

    invoke-direct {v0, v1}, Lcom/androidemu/n64/input/vkeypad/f;-><init>([I)V

    const v1, 0x7f020004

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v3, "hideCButtons"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0
.end method

.method public e()Lcom/androidemu/n64/input/vkeypad/Control;
    .locals 5

    new-instance v0, Lcom/androidemu/n64/input/vkeypad/c;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lcom/androidemu/n64/input/vkeypad/c;-><init>(I)V

    const v1, 0x7f020008

    iget-object v2, p0, Lcom/androidemu/n64/input/vkeypad/k;->f:Landroid/content/SharedPreferences;

    const-string v3, "hideStartButton"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/androidemu/n64/input/vkeypad/k;->a(Lcom/androidemu/n64/input/vkeypad/Control;IZ)Lcom/androidemu/n64/input/vkeypad/Control;

    move-result-object v0

    return-object v0
.end method
