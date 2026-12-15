.class public Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;
.super Lcom/androidemu/n64/input/KeyMappingSettings;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/KeyMappingSettings;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;)I
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->a:I

    return v0
.end method

.method static c(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bt"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->a:I

    invoke-static {p1, v0}, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->c(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected b(Ljava/lang/String;I)Lcom/androidemu/n64/input/KeyPreference;
    .locals 2

    new-instance v0, Lcom/androidemu/n64/input/bluez/f;

    invoke-direct {v0, p0, p0}, Lcom/androidemu/n64/input/bluez/f;-><init>(Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;Landroid/content/Context;)V

    iget v1, p0, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->a:I

    invoke-static {p1, v1}, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->c(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/KeyPreference;->setKey(Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/KeyPreference;->setDefaultValue(Ljava/lang/Object;)V

    return-object v0
.end method
