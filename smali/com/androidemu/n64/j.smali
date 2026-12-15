.class Lcom/androidemu/n64/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/androidemu/n64/Emulator$RumbleCallback;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/EmulatorActivity;

.field private final b:[J


# direct methods
.method constructor <init>(Lcom/androidemu/n64/EmulatorActivity;)V
    .locals 4

    iput-object p1, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [J

    const/4 v1, 0x1

    const-wide/16 v2, 0x1f4

    aput-wide v2, v0, v1

    iput-object v0, p0, Lcom/androidemu/n64/j;->b:[J

    return-void
.end method


# virtual methods
.method public onStartVibrate(I)V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/androidemu/n64/input/bluez/a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/androidemu/n64/input/bluez/a;->a(IZ)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->d(Lcom/androidemu/n64/EmulatorActivity;)Landroid/os/Vibrator;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/j;->b:[J

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate([JI)V

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Z)V

    goto :goto_0
.end method

.method public onStopVibrate(I)V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/androidemu/n64/input/bluez/a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/androidemu/n64/input/bluez/a;->a(IZ)V

    :cond_0
    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->d(Lcom/androidemu/n64/EmulatorActivity;)Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/j;->a:Lcom/androidemu/n64/EmulatorActivity;

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Z)V

    :cond_1
    return-void
.end method
