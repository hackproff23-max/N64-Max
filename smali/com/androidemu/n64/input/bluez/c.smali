.class Lcom/androidemu/n64/input/bluez/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/bluez/a;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/bluez/a;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/bluez/c;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    const-string v0, "bt"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-le v0, v1, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x31

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/c;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v1

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/c;->a:Lcom/androidemu/n64/input/bluez/a;

    invoke-static {v1}, Lcom/androidemu/n64/input/bluez/a;->a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;

    move-result-object v1

    aget-object v0, v1, v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/androidemu/n64/input/bluez/e;->c:Z

    :cond_0
    return-void
.end method
