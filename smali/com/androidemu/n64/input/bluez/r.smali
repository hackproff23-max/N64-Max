.class Lcom/androidemu/n64/input/bluez/r;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/r;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/r;->a:Lcom/androidemu/n64/input/bluez/DeviceScanActivity;

    invoke-static {v0}, Lcom/androidemu/n64/input/bluez/DeviceScanActivity;->e(Lcom/androidemu/n64/input/bluez/DeviceScanActivity;)V

    return-void
.end method
