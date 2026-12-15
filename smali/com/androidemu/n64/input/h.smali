.class public Lcom/androidemu/n64/input/h;
.super Lcom/androidemu/n64/input/a;


# instance fields
.field final c:Landroid/view/View$OnKeyListener;

.field private d:Landroid/content/SharedPreferences;

.field private e:Lcom/androidemu/n64/input/k;

.field private f:Landroid/util/SparseArray;

.field private g:[I

.field private h:Z

.field private final i:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/androidemu/n64/input/b;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/androidemu/n64/input/a;-><init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V

    new-instance v0, Landroid/util/SparseArray;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/androidemu/n64/input/h;->f:Landroid/util/SparseArray;

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/androidemu/n64/input/h;->g:[I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/androidemu/n64/input/h;->h:Z

    new-instance v0, Lcom/androidemu/n64/input/i;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/i;-><init>(Lcom/androidemu/n64/input/h;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/h;->c:Landroid/view/View$OnKeyListener;

    new-instance v0, Lcom/androidemu/n64/input/j;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/j;-><init>(Lcom/androidemu/n64/input/h;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/h;->i:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/h;->d:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->d:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/androidemu/n64/input/h;->i:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->c:Landroid/view/View$OnKeyListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xc

    if-lt v0, v1, :cond_0

    new-instance v0, Lcom/androidemu/n64/input/k;

    invoke-direct {v0, p1, p2}, Lcom/androidemu/n64/input/k;-><init>(Landroid/view/View;Lcom/androidemu/n64/input/b;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/h;->e:Lcom/androidemu/n64/input/k;

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/h;)Landroid/util/SparseArray;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->f:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/h;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/androidemu/n64/input/h;->h:Z

    return-void
.end method

.method static synthetic b(Lcom/androidemu/n64/input/h;)[I
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->g:[I

    return-object v0
.end method

.method private c()V
    .locals 10

    const/4 v2, 0x0

    sget-object v4, Lcom/androidemu/n64/input/KeyMappingSettings;->b:[I

    sget-object v5, Lcom/androidemu/n64/input/KeyMappingSettings;->c:[I

    sget-object v6, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->f:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    move v3, v2

    :goto_0
    const/4 v0, 0x4

    if-lt v3, v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, v3}, Lcom/androidemu/n64/input/h;->a(I)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_1
    array-length v0, v6

    if-ge v1, v0, :cond_1

    aget-object v0, v6, v1

    invoke-static {v0, v3}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    iget-object v7, p0, Lcom/androidemu/n64/input/h;->d:Landroid/content/SharedPreferences;

    aget v8, v5, v1

    invoke-interface {v7, v0, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->f:Landroid/util/SparseArray;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v7, v8}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_3

    shr-int/lit8 v8, v0, 0xe

    and-int/lit8 v8, v8, 0x3

    if-ne v8, v3, :cond_4

    :cond_3
    aget v8, v4, v1

    shl-int/lit8 v9, v3, 0xe

    or-int/2addr v8, v9

    iget-object v9, p0, Lcom/androidemu/n64/input/h;->f:Landroid/util/SparseArray;

    or-int/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v9, v7, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_4
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-boolean v0, p0, Lcom/androidemu/n64/input/h;->h:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/androidemu/n64/input/h;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/androidemu/n64/input/h;->h:Z

    :cond_0
    return-void
.end method

.method public a(I)Z
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->d:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enableController_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public b(I)I
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/input/h;->g:[I

    aget v0, v0, p1

    if-nez p1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/h;->e:Lcom/androidemu/n64/input/k;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/h;->e:Lcom/androidemu/n64/input/k;

    invoke-virtual {v1}, Lcom/androidemu/n64/input/k;->a()I

    move-result v1

    or-int/2addr v0, v1

    :cond_0
    return v0
.end method
