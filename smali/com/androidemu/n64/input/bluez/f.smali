.class Lcom/androidemu/n64/input/bluez/f;
.super Lcom/androidemu/n64/input/KeyPreference;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

.field private final b:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/f;->a:Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

    invoke-direct {p0, p2}, Lcom/androidemu/n64/input/KeyPreference;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/androidemu/n64/input/bluez/g;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/g;-><init>(Lcom/androidemu/n64/input/bluez/f;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/f;->b:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/f;)Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/f;->a:Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

    return-object v0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/f;I)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/androidemu/n64/input/bluez/f;->b(I)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/app/AlertDialog$Builder;)V
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/f;->a:Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/f;->b:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hexad.bluezime.keypress"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/androidemu/n64/input/KeyPreference;->onDismiss(Landroid/content/DialogInterface;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/f;->a:Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/f;->b:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
