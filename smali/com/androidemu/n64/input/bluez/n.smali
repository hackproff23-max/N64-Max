.class Lcom/androidemu/n64/input/bluez/n;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/n;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/n;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    iget-object v0, v0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/n;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->b(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f060090

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/n;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->c(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/n;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->d(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/widget/Button;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method
