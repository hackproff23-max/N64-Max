.class Lcom/androidemu/n64/EmulatorActivity$GLCallback;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/Emulator$GLCallback;


# instance fields
.field final synthetic this$0:Lcom/androidemu/n64/EmulatorActivity;


# direct methods
.method private constructor <init>(Lcom/androidemu/n64/EmulatorActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/EmulatorActivity$GLCallback;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/EmulatorActivity$GLCallback;-><init>(Lcom/androidemu/n64/EmulatorActivity;)V

    return-void
.end method


# virtual methods
.method public onDrawGL()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->g(Lcom/androidemu/n64/EmulatorActivity;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v1}, Lcom/androidemu/n64/EmulatorActivity;->g(Lcom/androidemu/n64/EmulatorActivity;)Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/androidemu/n64/EmulatorActivity;->a(Lcom/androidemu/n64/EmulatorActivity;Ljava/io/File;)V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;Ljava/io/File;)V

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->d()V

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->f(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/o;->d()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->clearGL()V

    return-void
.end method

.method public onResizeGL(II)V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->clearGL()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(II)V

    :cond_0
    return-void
.end method

.method public onStartGL()V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->f(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/o;->b()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->e()V

    :cond_0
    return-void
.end method

.method public onStopGL()V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity$GLCallback;->this$0:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->f(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/androidemu/n64/o;->c()V

    return-void
.end method
