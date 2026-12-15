.class Lcom/androidemu/n64/input/bluez/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/m;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/m;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/m;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-static {v1, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;Landroid/bluetooth/BluetoothDevice;)V

    :cond_0
    return-void
.end method
