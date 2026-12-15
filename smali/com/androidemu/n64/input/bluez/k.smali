.class Lcom/androidemu/n64/input/bluez/k;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/BluezSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/k;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/k;->a:Lcom/androidemu/n64/input/bluez/BluezSettings;

    check-cast p2, Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method
