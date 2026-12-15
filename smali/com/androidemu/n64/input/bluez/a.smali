.class public Lcom/androidemu/n64/input/bluez/a;
.super Lcom/androidemu/n64/input/a;


# instance fields
.field private final c:[Lcom/androidemu/n64/input/bluez/e;

.field private final d:Landroid/content/BroadcastReceiver;

.field private final e:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private final f:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lcom/androidemu/n64/input/a;-><init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/androidemu/n64/input/bluez/e;

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    new-instance v0, Lcom/androidemu/n64/input/bluez/b;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/b;-><init>(Lcom/androidemu/n64/input/bluez/a;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->d:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/androidemu/n64/input/bluez/c;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/c;-><init>(Lcom/androidemu/n64/input/bluez/a;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->e:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    new-instance v0, Lcom/androidemu/n64/input/bluez/d;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/d;-><init>(Lcom/androidemu/n64/input/bluez/a;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->f:Landroid/content/BroadcastReceiver;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->e:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method static a(Landroid/content/Intent;)I
    .locals 3

    const-string v0, "com.hexad.bluezime.sessionid"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, "com.androidemu.n64.pad-"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-ne v1, v2, :cond_0

    const-string v1, "com.androidemu.n64.pad-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_1
    const-string v1, "com.androidemu.n64.pad-"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    goto :goto_0
.end method

.method static a(Ljava/lang/String;I)Landroid/content/Intent;
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.hexad.bluezime"

    const-string v2, "com.hexad.bluezime.BluezService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.hexad.bluezime.sessionid"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "com.androidemu.n64.pad-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/a;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/bluez/a;->c(I)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.hexad.bluezime"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/a;)[Lcom/androidemu/n64/input/bluez/e;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    return-object v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/bluez/a;)Lcom/androidemu/n64/input/b;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->b:Lcom/androidemu/n64/input/b;

    return-object v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/bluez/a;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/bluez/a;->d(I)V

    return-void
.end method

.method private c(I)V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    new-instance v1, Lcom/androidemu/n64/input/bluez/e;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/androidemu/n64/input/bluez/e;-><init>(Lcom/androidemu/n64/input/bluez/e;)V

    aput-object v1, v0, p1

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    iput v3, v0, Lcom/androidemu/n64/input/bluez/e;->a:I

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    iget-object v0, v0, Lcom/androidemu/n64/input/bluez/e;->b:Landroid/util/SparseArray;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    iget-boolean v0, v0, Lcom/androidemu/n64/input/bluez/e;->c:Z

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    iput-boolean v3, v0, Lcom/androidemu/n64/input/bluez/e;->c:Z

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/bluez/a;->e(I)Landroid/util/SparseArray;

    move-result-object v1

    iput-object v1, v0, Lcom/androidemu/n64/input/bluez/e;->b:Landroid/util/SparseArray;

    :cond_2
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->b:Lcom/androidemu/n64/input/b;

    invoke-interface {v0, p1}, Lcom/androidemu/n64/input/b;->b(I)V

    return-void
.end method

.method private d(I)V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->b:Lcom/androidemu/n64/input/b;

    invoke-interface {v0, p1}, Lcom/androidemu/n64/input/b;->b(I)V

    return-void
.end method

.method private e(I)Landroid/util/SparseArray;
    .locals 10

    const/4 v2, 0x0

    sget-object v3, Lcom/androidemu/n64/input/KeyMappingSettings;->b:[I

    sget-object v4, Lcom/androidemu/n64/input/KeyMappingSettings;->c:[I

    sget-object v5, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    new-instance v7, Landroid/util/SparseArray;

    invoke-direct {v7}, Landroid/util/SparseArray;-><init>()V

    move v1, v2

    :goto_0
    array-length v0, v5

    if-lt v1, v0, :cond_0

    return-object v7

    :cond_0
    aget-object v0, v5, v1

    invoke-static {v0, p1}, Lcom/androidemu/n64/input/bluez/BluezKeyMappingSettings;->c(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    aget v8, v4, v1

    invoke-interface {v6, v0, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    aget v9, v3, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    or-int/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v7, v8, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method


# virtual methods
.method public a()V
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->d:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hexad.bluezime.currentstate"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->d:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hexad.bluezime.connected"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->d:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hexad.bluezime.disconnected"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->f:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hexad.bluezime.directionalchange"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->f:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.hexad.bluezime.keypress"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    const-string v2, "com.hexad.bluezime.getstate"

    invoke-static {v2, v0}, Lcom/androidemu/n64/input/bluez/a;->a(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public final a(IZ)V
    .locals 2

    const-string v0, "com.hexad.bluezime.featurechange"

    invoke-static {v0, p1}, Lcom/androidemu/n64/input/bluez/a;->a(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "rumble"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public a(I)Z
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public b(I)I
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->c:[Lcom/androidemu/n64/input/bluez/e;

    aget-object v0, v0, p1

    iget v0, v0, Lcom/androidemu/n64/input/bluez/e;->a:I

    goto :goto_0
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/a;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/a;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
