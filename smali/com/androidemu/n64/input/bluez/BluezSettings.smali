.class public Lcom/androidemu/n64/input/bluez/BluezSettings;
.super Landroid/preference/PreferenceActivity;


# instance fields
.field private a:I

.field private b:Landroid/content/SharedPreferences;

.field private c:Landroid/preference/CheckBoxPreference;

.field private d:Landroid/preference/ListPreference;

.field private e:Landroid/preference/ListPreference;

.field private f:Landroid/preference/Preference;

.field private final g:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    new-instance v0, Lcom/androidemu/n64/input/bluez/h;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/bluez/h;-><init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/BluezSettings;)I
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->a:I

    return v0
.end method

.method private a(Ljava/lang/String;)Landroid/content/Intent;
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->a:I

    invoke-static {p1, v0}, Lcom/androidemu/n64/input/bluez/a;->a(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private a()V
    .locals 6

    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    new-array v2, v0, [Ljava/lang/CharSequence;

    array-length v0, v2

    new-array v3, v0, [Ljava/lang/CharSequence;

    const/4 v0, 0x0

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f060036

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v1

    const-string v0, "<scan>"

    aput-object v0, v3, v1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v0, v2}, Landroid/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v0, v3}, Landroid/preference/ListPreference;->setEntryValues([Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v1

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "com.hexad.bluezime.connect"

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "address"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "driver"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method static synthetic a([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/bluez/BluezSettings;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    return-object v0
.end method

.method private b()V
    .locals 3

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0, v2}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    const v1, 0x7f060031

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v0, p1}, Landroid/preference/ListPreference;->findIndexOfValue(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v2}, Landroid/preference/ListPreference;->getEntries()[Ljava/lang/CharSequence;

    move-result-object v2

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private static b([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    const/4 v2, 0x0

    array-length v0, p0

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    array-length v1, p0

    invoke-static {p0, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v1, p0

    aput-object p1, v0, v1

    return-object v0
.end method

.method private c()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0, v2}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    const v1, 0x7f060032

    invoke-virtual {v0, v1}, Landroid/preference/CheckBoxPreference;->setSummary(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setEnabled(Z)V

    return-void
.end method

.method static synthetic c(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->b()V

    return-void
.end method

.method static synthetic d(Lcom/androidemu/n64/input/bluez/BluezSettings;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->c()V

    return-void
.end method

.method static synthetic e(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/CheckBoxPreference;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    return-object v0
.end method

.method static synthetic f(Lcom/androidemu/n64/input/bluez/BluezSettings;)Landroid/preference/ListPreference;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    return-object v0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v0, -0x1

    packed-switch p1, :pswitch_data_0

    invoke-super {p0, p1, p2, p3}, Landroid/preference/PreferenceActivity;->onActivityResult(IILandroid/content/Intent;)V

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v0}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v1}, Landroid/preference/ListPreference;->getValue()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/preference/CheckBoxPreference;->setChecked(Z)V

    invoke-direct {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_1
    if-ne p2, v0, :cond_0

    const-string v0, "device"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v2}, Landroid/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    const v7, 0x7f060035

    const v6, 0x7f060034

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "controller-no"

    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->a:I

    iget v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->a:I

    add-int/lit8 v0, v0, 0x1

    const v1, 0x7f06002e

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-virtual {p0, v1, v2}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->setTitle(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->b:Landroid/content/SharedPreferences;

    new-instance v1, Landroid/preference/CheckBoxPreference;

    invoke-direct {v1, p0}, Landroid/preference/CheckBoxPreference;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    const v2, 0x7f060030

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {p0, v2, v3}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/CheckBoxPreference;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    new-instance v2, Lcom/androidemu/n64/input/bluez/i;

    invoke-direct {v2, p0}, Lcom/androidemu/n64/input/bluez/i;-><init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    invoke-virtual {v1, v2}, Landroid/preference/CheckBoxPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    new-instance v1, Landroid/preference/ListPreference;

    invoke-direct {v1, p0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "controller_device_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v1, v6}, Landroid/preference/ListPreference;->setTitle(I)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v1, v6}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    iget-object v2, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->b:Landroid/content/SharedPreferences;

    iget-object v3, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v3}, Landroid/preference/ListPreference;->getKey()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    new-instance v2, Lcom/androidemu/n64/input/bluez/j;

    invoke-direct {v2, p0}, Lcom/androidemu/n64/input/bluez/j;-><init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    invoke-virtual {v1, v2}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    invoke-direct {p0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a()V

    new-instance v1, Landroid/preference/ListPreference;

    invoke-direct {v1, p0}, Landroid/preference/ListPreference;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "controller_driver_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/preference/ListPreference;->setKey(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v0, v7}, Landroid/preference/ListPreference;->setTitle(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v0, v7}, Landroid/preference/ListPreference;->setDialogTitle(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    new-instance v1, Lcom/androidemu/n64/input/bluez/k;

    invoke-direct {v1, p0}, Lcom/androidemu/n64/input/bluez/k;-><init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v0, v5}, Landroid/preference/ListPreference;->setEnabled(Z)V

    new-instance v0, Landroid/preference/Preference;

    invoke-direct {v0, p0}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    const v1, 0x7f060028

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(I)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    new-instance v1, Lcom/androidemu/n64/input/bluez/l;

    invoke-direct {v1, p0}, Lcom/androidemu/n64/input/bluez/l;-><init>(Lcom/androidemu/n64/input/bluez/BluezSettings;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    invoke-virtual {v0, v5}, Landroid/preference/Preference;->setEnabled(Z)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->getPreferenceManager()Landroid/preference/PreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/preference/PreferenceManager;->createPreferenceScreen(Landroid/content/Context;)Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->c:Landroid/preference/CheckBoxPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->d:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->e:Landroid/preference/ListPreference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    iget-object v1, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->f:Landroid/preference/Preference;

    invoke-virtual {v0, v1}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->setPreferenceScreen(Landroid/preference/PreferenceScreen;)V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hexad.bluezime.config"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hexad.bluezime.currentstate"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hexad.bluezime.connected"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hexad.bluezime.disconnected"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hexad.bluezime.connecting"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.hexad.bluezime.error"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/bluez/BluezSettings;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string v0, "com.hexad.bluezime.getconfig"

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const-string v0, "com.hexad.bluezime.getstate"

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->a(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/preference/PreferenceActivity;->onDestroy()V

    iget-object v0, p0, Lcom/androidemu/n64/input/bluez/BluezSettings;->g:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/bluez/BluezSettings;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
