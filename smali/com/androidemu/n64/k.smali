.class Lcom/androidemu/n64/k;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/EmulatorActivity;


# direct methods
.method private constructor <init>(Lcom/androidemu/n64/EmulatorActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/k;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/k;-><init>(Lcom/androidemu/n64/EmulatorActivity;)V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Lcom/androidemu/n64/Emulator;->resizeGL(II)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    new-instance v1, Lcom/androidemu/n64/o;

    invoke-direct {v1, p1}, Lcom/androidemu/n64/o;-><init>(Landroid/view/SurfaceHolder;)V

    invoke-static {v0, v1}, Lcom/androidemu/n64/EmulatorActivity;->a(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/o;)V

    iget-object v0, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    new-instance v1, Lcom/androidemu/n64/EmulatorActivity$GLCallback;

    iget-object v2, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/androidemu/n64/EmulatorActivity$GLCallback;-><init>(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/EmulatorActivity$GLCallback;)V

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setGLCallback(Lcom/androidemu/n64/Emulator$GLCallback;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setGLCallback(Lcom/androidemu/n64/Emulator$GLCallback;)V

    iget-object v0, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->f(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/o;->a()V

    iget-object v0, p0, Lcom/androidemu/n64/k;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0, v1}, Lcom/androidemu/n64/EmulatorActivity;->a(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/o;)V

    return-void
.end method
