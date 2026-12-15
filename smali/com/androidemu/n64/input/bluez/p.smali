.class Lcom/androidemu/n64/input/bluez/p;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/p;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "android.bluetooth.device.extra.BOND_STATE"

    const/16 v1, 0xa

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/p;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    const-string v0, "android.bluetooth.device.extra.DEVICE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;Landroid/bluetooth/BluetoothDevice;)V

    :cond_0
    return-void
.end method
