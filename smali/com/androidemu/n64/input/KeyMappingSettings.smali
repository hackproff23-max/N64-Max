.class public Lcom/androidemu/n64/input/KeyMappingSettings;
.super Landroid/preference/PreferenceActivity;


# static fields
.field public static final b:[I

.field public static final c:[I

.field public static final d:[Ljava/lang/String;

.field private static final e:[I


# instance fields
.field protected a:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v8, 0x0

    const/16 v7, 0x17

    const/16 v6, 0x8

    const/4 v5, 0x2

    const/4 v4, 0x1

    new-array v0, v7, [I

    aput v5, v0, v8

    aput v4, v0, v4

    aput v6, v0, v5

    const/4 v1, 0x3

    const/4 v2, 0x4

    aput v2, v0, v1

    const/4 v1, 0x4

    const/16 v2, 0x200

    aput v2, v0, v1

    const/4 v1, 0x5

    const/16 v2, 0x100

    aput v2, v0, v1

    const/4 v1, 0x6

    const/16 v2, 0x800

    aput v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x400

    aput v2, v0, v1

    const/16 v1, 0x10

    aput v1, v0, v6

    const/16 v1, 0x9

    const/16 v2, 0x80

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x40

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x2000

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x1000

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0x20

    aput v2, v0, v1

    const/16 v1, 0xe

    sget v2, Lcom/androidemu/n64/Emulator;->a:I

    aput v2, v0, v1

    const/16 v1, 0xf

    sget v2, Lcom/androidemu/n64/Emulator;->b:I

    aput v2, v0, v1

    const/16 v1, 0x10

    sget v2, Lcom/androidemu/n64/Emulator;->c:I

    aput v2, v0, v1

    const/16 v1, 0x11

    sget v2, Lcom/androidemu/n64/Emulator;->d:I

    aput v2, v0, v1

    const/16 v1, 0x12

    sget v2, Lcom/androidemu/n64/Emulator;->c:I

    sget v3, Lcom/androidemu/n64/Emulator;->a:I

    or-int/2addr v2, v3

    aput v2, v0, v1

    const/16 v1, 0x13

    sget v2, Lcom/androidemu/n64/Emulator;->c:I

    sget v3, Lcom/androidemu/n64/Emulator;->b:I

    or-int/2addr v2, v3

    aput v2, v0, v1

    const/16 v1, 0x14

    sget v2, Lcom/androidemu/n64/Emulator;->d:I

    sget v3, Lcom/androidemu/n64/Emulator;->a:I

    or-int/2addr v2, v3

    aput v2, v0, v1

    const/16 v1, 0x15

    sget v2, Lcom/androidemu/n64/Emulator;->d:I

    sget v3, Lcom/androidemu/n64/Emulator;->b:I

    or-int/2addr v2, v3

    aput v2, v0, v1

    const/16 v1, 0x16

    const/16 v2, 0xc0

    aput v2, v0, v1

    sput-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->b:[I

    new-array v0, v7, [I

    const/16 v1, 0x15

    aput v1, v0, v8

    const/16 v1, 0x16

    aput v1, v0, v4

    const/16 v1, 0x13

    aput v1, v0, v5

    const/4 v1, 0x3

    const/16 v2, 0x14

    aput v2, v0, v1

    const/16 v1, 0x6c

    aput v1, v0, v6

    const/16 v1, 0x9

    const/16 v2, 0x60

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x61

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0x68

    aput v2, v0, v1

    const/16 v1, 0xc

    const/16 v2, 0x67

    aput v2, v0, v1

    const/16 v1, 0xd

    const/16 v2, 0x66

    aput v2, v0, v1

    sput-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->c:[I

    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "km_dpad_left"

    aput-object v1, v0, v8

    const-string v1, "km_dpad_right"

    aput-object v1, v0, v4

    const-string v1, "km_dpad_up"

    aput-object v1, v0, v5

    const/4 v1, 0x3

    const-string v2, "km_dpad_down"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "km_c_left"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "km_c_right"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "km_c_up"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "km_c_down"

    aput-object v2, v0, v1

    const-string v1, "km_start"

    aput-object v1, v0, v6

    const/16 v1, 0x9

    const-string v2, "km_A"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "km_B"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "km_TL"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "km_TR"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "km_TZ"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "km_analog_left"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "km_analog_right"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "km_analog_up"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "km_analog_down"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "km_analog_upleft"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "km_analog_upright"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "km_analog_downleft"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "km_analog_downright"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "km_AB"

    aput-object v2, v0, v1

    sput-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    new-array v0, v7, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->e:[I

    sget-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->b:[I

    array-length v0, v0

    sget-object v1, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    array-length v1, v1

    if-ne v1, v0, :cond_0

    sget-object v1, Lcom/androidemu/n64/input/KeyMappingSettings;->e:[I

    array-length v1, v1

    if-ne v1, v0, :cond_0

    sget-object v1, Lcom/androidemu/n64/input/KeyMappingSettings;->c:[I

    array-length v1, v1

    if-eq v1, v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Key configurations are not consistent"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_1
    return-void

    nop

    :array_0
    .array-data 4
        0x7f06007c
        0x7f06007d
        0x7f06007e
        0x7f06007f
        0x7f060080
        0x7f060081
        0x7f060082
        0x7f060083
        0x7f060084
        0x7f060085
        0x7f060086
        0x7f060087
        0x7f060088
        0x7f060089
        0x7f060078
        0x7f060079
        0x7f06007a
        0x7f06007b
        0x7f06008a
        0x7f06008b
        0x7f06008c
        0x7f06008d
        0x7f06008e
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method

.method static a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    if-lez p1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "kb"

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

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private a(Landroid/preference/PreferenceGroup;II)V
    .locals 2

    :goto_0
    if-lt p2, p3, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    aget-object v0, v0, p2

    sget-object v1, Lcom/androidemu/n64/input/KeyMappingSettings;->c:[I

    aget v1, v1, p2

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/KeyMappingSettings;->b(Ljava/lang/String;I)Lcom/androidemu/n64/input/KeyPreference;

    move-result-object v0

    sget-object v1, Lcom/androidemu/n64/input/KeyMappingSettings;->e:[I

    aget v1, v1, p2

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/KeyPreference;->setTitle(I)V

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceGroup;->addPreference(Landroid/preference/Preference;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method

.method private a([I)V
    .locals 5

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, p1

    if-lt v1, v0, :cond_0

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void

    :cond_0
    sget-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/androidemu/n64/input/KeyMappingSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/KeyPreference;

    aget v4, p1, v1

    invoke-virtual {v0, v4}, Lcom/androidemu/n64/input/KeyPreference;->a(I)V

    aget v0, p1, v1

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method private a()[I
    .locals 3

    sget-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    array-length v0, v0

    new-array v2, v0, [I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v0, v2

    if-lt v1, v0, :cond_0

    return-object v2

    :cond_0
    sget-object v0, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/KeyPreference;

    invoke-virtual {v0}, Lcom/androidemu/n64/input/KeyPreference;->a()I

    move-result v0

    aput v0, v2, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/KeyMappingSettings;)[I
    .locals 1

    invoke-direct {p0}, Lcom/androidemu/n64/input/KeyMappingSettings;->a()[I

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/KeyMappingSettings;->a:I

    invoke-static {p1, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected b(Ljava/lang/String;I)Lcom/androidemu/n64/input/KeyPreference;
    .locals 2

    new-instance v0, Lcom/androidemu/n64/input/KeyPreference;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/KeyPreference;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/androidemu/n64/input/KeyMappingSettings;->a:I

    invoke-static {p1, v1}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/KeyPreference;->setKey(Ljava/lang/String;)V

    iget v1, p0, Lcom/androidemu/n64/input/KeyMappingSettings;->a:I

    if-nez v1, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/KeyPreference;->setDefaultValue(Ljava/lang/Object;)V

    :cond_0
    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const-string v0, "key-values"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->a([I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/16 v5, 0x12

    const/16 v4, 0xe

    const/4 v3, 0x0

    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyMappingSettings;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "controller-no"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/input/KeyMappingSettings;->a:I

    const v0, 0x7f06002e

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lcom/androidemu/n64/input/KeyMappingSettings;->a:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/KeyMappingSettings;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyMappingSettings;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/preference/PreferenceManager;->createPreferenceScreen(Landroid/content/Context;)Landroid/preference/PreferenceScreen;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->setPreferenceScreen(Landroid/preference/PreferenceScreen;)V

    new-instance v1, Landroid/preference/Preference;

    invoke-direct {v1, p0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v2, 0x7f06006a

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setTitle(I)V

    new-instance v2, Lcom/androidemu/n64/input/d;

    invoke-direct {v2, p0}, Lcom/androidemu/n64/input/d;-><init>(Lcom/androidemu/n64/input/KeyMappingSettings;)V

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    new-instance v1, Landroid/preference/Preference;

    invoke-direct {v1, p0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    const v2, 0x7f06006b

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setTitle(I)V

    new-instance v2, Lcom/androidemu/n64/input/e;

    invoke-direct {v2, p0}, Lcom/androidemu/n64/input/e;-><init>(Lcom/androidemu/n64/input/KeyMappingSettings;)V

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    new-instance v1, Landroid/preference/PreferenceCategory;

    invoke-direct {v1, p0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v2, 0x7f060028

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    invoke-direct {p0, v0, v3, v4}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Landroid/preference/PreferenceGroup;II)V

    new-instance v1, Landroid/preference/PreferenceCategory;

    invoke-direct {v1, p0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v2, 0x7f060073

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    invoke-direct {p0, v0, v4, v5}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Landroid/preference/PreferenceGroup;II)V

    new-instance v1, Landroid/preference/PreferenceCategory;

    invoke-direct {v1, p0}, Landroid/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    const v2, 0x7f060074

    invoke-virtual {v1, v2}, Landroid/preference/PreferenceCategory;->setTitle(I)V

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    sget-object v1, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    array-length v1, v1

    invoke-direct {p0, v0, v5, v1}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Landroid/preference/PreferenceGroup;II)V

    return-void
.end method
