.class public Lcom/androidemu/n64/input/bluez/DeviceScanActivity;
.super Landroid/app/Activity;


# instance fields
.field a:Ljava/util/ArrayList;

.field private b:Landroid/widget/TextView;

.field private c:Landroid/widget/ListView;

.field private d:Landroid/widget/ListView;

.field private e:Landroid/widget/LinearLayout;

.field private f:Landroid/widget/TextView;

.field private g:Landroid/widget/Button;

.field private h:Landroid/bluetooth/BluetoothAdapter;

.field private i:Landroid/widget/AdapterView$OnItemClickListener;

.field private j:Landroid/content/BroadcastReceiver;

.field private k:Landroid/content/BroadcastReceiver;

.field private l:Landroid/content/BroadcastReceiver;

.field private m:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Lcom/androidemu/n64/input/bluez/m;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/m;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->i:Landroid/widget/AdapterView$OnItemClickListener;

    new-instance v0, Lcom/androidemu/n64/input/bluez/n;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/n;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->j:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/androidemu/n64/input/bluez/o;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/o;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->k:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/androidemu/n64/input/bluez/p;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/p;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->l:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/androidemu/n64/input/bluez/q;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/q;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->m:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/bluetooth/BluetoothAdapter;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    return-object v0
.end method

.method private a()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    goto :goto_0
.end method

.method private a(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "device"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->finish()V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method static synthetic b(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->f:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic c(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->e:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic d(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)Landroid/widget/Button;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->g:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic e(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    invoke-direct {p0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const v4, 0x7f030004

    const/16 v3, 0x8

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->setContentView(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->setResult(I)V

    const v0, 0x7f080007

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->b:Landroid/widget/TextView;

    const v0, 0x7f080008

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->c:Landroid/widget/ListView;

    const v0, 0x7f08000a

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->d:Landroid/widget/ListView;

    const v0, 0x7f080005

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->e:Landroid/widget/LinearLayout;

    const v0, 0x7f080006

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->f:Landroid/widget/TextView;

    const v0, 0x7f080004

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->g:Landroid/widget/Button;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->j:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.adapter.action.DISCOVERY_STARTED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->k:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.adapter.action.DISCOVERY_FINISHED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->m:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.device.action.FOUND"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->l:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.device.action.BOND_STATE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const-string v1, "No bluetooth device found"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :goto_0
    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->c:Landroid/widget/ListView;

    new-instance v2, Lcom/androidemu/n64/input/bluez/s;

    invoke-direct {v2, p0, p0, v4, v0}, Lcom/androidemu/n64/input/bluez/s;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;Landroid/content/Context;ILjava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->b:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->c:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setVisibility(I)V

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->d:Landroid/widget/ListView;

    new-instance v1, Lcom/androidemu/n64/input/bluez/s;

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a:Ljava/util/ArrayList;

    invoke-direct {v1, p0, p0, v4, v2}, Lcom/androidemu/n64/input/bluez/s;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;Landroid/content/Context;ILjava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->c:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->i:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->d:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->i:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->g:Landroid/widget/Button;

    new-instance v1, Lcom/androidemu/n64/input/bluez/r;

    invoke-direct {v1, p0}, Lcom/androidemu/n64/input/bluez/r;-><init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->a()V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->h:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->k:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->m:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->l:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
