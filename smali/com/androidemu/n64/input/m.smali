.class public Lcom/androidemu/n64/input/m;
.super Lcom/androidemu/n64/input/a;


# instance fields
.field private c:Landroid/view/Display;

.field private d:Landroid/hardware/SensorManager;

.field private e:I

.field private f:F

.field private g:Landroid/hardware/SensorEventListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lcom/androidemu/n64/input/a;-><init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V

    const/high16 v0, 0x41f00000    # 30.0f

    iput v0, p0, Lcom/androidemu/n64/input/m;->f:F

    new-instance v0, Lcom/androidemu/n64/input/n;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/n;-><init>(Lcom/androidemu/n64/input/m;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/m;->g:Landroid/hardware/SensorEventListener;

    iget-object v0, p0, Lcom/androidemu/n64/input/m;->a:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/androidemu/n64/input/m;->d:Landroid/hardware/SensorManager;

    iget-object v0, p0, Lcom/androidemu/n64/input/m;->a:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/m;->c:Landroid/view/Display;

    return-void
.end method

.method static synthetic a(III)I
    .locals 1

    invoke-static {p0, p1, p2}, Lcom/androidemu/n64/input/m;->b(III)I

    move-result v0

    return v0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/m;)Landroid/view/Display;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/m;->c:Landroid/view/Display;

    return-object v0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/m;I)V
    .locals 0

    iput p1, p0, Lcom/androidemu/n64/input/m;->e:I

    return-void
.end method

.method static synthetic b(Lcom/androidemu/n64/input/m;)F
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/m;->f:F

    return v0
.end method

.method private static b(III)I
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
.method public a()V
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/input/m;->d:Landroid/hardware/SensorManager;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/m;->d:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/androidemu/n64/input/m;->g:Landroid/hardware/SensorEventListener;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method

.method public b(I)I
    .locals 1

    if-nez p1, :cond_0

    iget v0, p0, Lcom/androidemu/n64/input/m;->e:I

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/m;->d:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/androidemu/n64/input/m;->g:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public final c(I)V
    .locals 1

    mul-int/lit8 v0, p1, 0x3

    rsub-int/lit8 v0, v0, 0x28

    int-to-float v0, v0

    iput v0, p0, Lcom/androidemu/n64/input/m;->f:F

    return-void
.end method
