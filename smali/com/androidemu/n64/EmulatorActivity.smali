.class public Lcom/androidemu/n64/EmulatorActivity;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field private final a:Lcom/androidemu/n64/Emulator;

.field private b:Ljava/io/File;

.field private c:Ljava/io/File;

.field private d:Lcom/androidemu/n64/a/a;

.field private e:Landroid/view/View;

.field private f:Lcom/androidemu/n64/o;

.field private g:Landroid/os/Vibrator;

.field private h:Ljava/util/ArrayList;

.field private i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

.field private j:Lcom/androidemu/n64/input/m;

.field private k:Lcom/androidemu/n64/input/bluez/a;

.field private l:Landroid/content/SharedPreferences;

.field private m:Ljava/io/File;

.field private n:Z

.field private o:I

.field private p:I

.field private q:I

.field private r:I

.field private s:I

.field private t:Lcom/androidemu/n64/input/b;

.field private u:Lcom/androidemu/n64/Emulator$RumbleCallback;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    invoke-static {}, Lcom/androidemu/n64/Emulator;->a()Lcom/androidemu/n64/Emulator;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    new-instance v0, Lcom/androidemu/n64/i;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/i;-><init>(Lcom/androidemu/n64/EmulatorActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->t:Lcom/androidemu/n64/input/b;

    new-instance v0, Lcom/androidemu/n64/j;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/j;-><init>(Lcom/androidemu/n64/EmulatorActivity;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->u:Lcom/androidemu/n64/Emulator$RumbleCallback;

    return-void
.end method

.method private static a(Ljava/lang/String;)J
    .locals 5

    const/16 v4, 0x10

    const/4 v0, 0x0

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    const/16 v2, 0x9

    const/16 v3, 0xd

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method static synthetic a(Lcom/androidemu/n64/EmulatorActivity;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    return-object v0
.end method

.method private a()V
    .locals 10

    const/4 v2, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->getRomGoodName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->a(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v5

    const-string v0, "UTF-8"

    invoke-interface {v5, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v0

    move-object v4, v2

    :goto_0
    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_0
    :goto_1
    return-void

    :cond_1
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    :try_start_3
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "cheat"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v0, 0x0

    const-string v3, "name"

    invoke-interface {v5, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    :goto_2
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    move-object v4, v3

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_7

    const-string v3, "code"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result v0

    if-eqz v0, :cond_7

    :try_start_4
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->a(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v3, v4

    goto :goto_2

    :catch_0
    move-exception v0

    :try_start_5
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    move-object v3, v2

    goto :goto_2

    :cond_3
    const/4 v3, 0x3

    if-ne v0, v3, :cond_7

    const-string v0, "cheat"

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v7, v0, [J

    const/4 v0, 0x0

    move v3, v0

    :goto_3
    array-length v0, v7

    if-lt v3, v0, :cond_5

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0, v4, v7}, Lcom/androidemu/n64/Emulator;->addCheat(Ljava/lang/String;[J)V

    :cond_4
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    move-object v3, v2

    goto :goto_2

    :cond_5
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    aput-wide v8, v7, v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v2

    :goto_4
    if-eqz v1, :cond_6

    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    :cond_6
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    move-exception v0

    goto/16 :goto_1

    :catchall_1
    move-exception v0

    goto :goto_4

    :cond_7
    move-object v3, v4

    goto :goto_2
.end method

.method static synthetic a(Lcom/androidemu/n64/EmulatorActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/EmulatorActivity;->c(I)V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/o;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/EmulatorActivity;->f:Lcom/androidemu/n64/o;

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/EmulatorActivity;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/EmulatorActivity;->d(Ljava/io/File;)V

    return-void
.end method

.method private a(Z)V
    .locals 2

    new-instance v1, Landroid/content/Intent;

    const-class v0, Lcom/androidemu/n64/StateSlotsActivity;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->c:Ljava/io/File;

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string v0, "saveMode"

    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/androidemu/n64/EmulatorActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private a(I)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x4

    if-ne p1, v1, :cond_1

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    invoke-virtual {v1}, Lcom/androidemu/n64/a/a;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->e:Landroid/view/View;

    invoke-virtual {v1, v2}, Lcom/androidemu/n64/a/a;->b(Landroid/view/View;)V

    :goto_0
    return v0

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->e:Landroid/view/View;

    invoke-virtual {v1, v2}, Lcom/androidemu/n64/a/a;->a(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/androidemu/n64/EmulatorActivity;->p:I

    if-ne p1, v1, :cond_2

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->f()V

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/androidemu/n64/EmulatorActivity;->q:I

    if-ne p1, v1, :cond_3

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->g()V

    goto :goto_0

    :cond_3
    iget v1, p0, Lcom/androidemu/n64/EmulatorActivity;->r:I

    if-ne p1, v1, :cond_4

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->c()V

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private a(Ljava/io/File;)Z
    .locals 7

    const/4 v3, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v4

    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v3, 0x2000

    :try_start_2
    new-array v3, v3, [B

    :goto_1
    invoke-virtual {v4, v3}, Ljava/io/InputStream;->read([B)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-result v5

    if-gtz v5, :cond_3

    if-eqz v2, :cond_2

    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_2
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_3
    const/4 v6, 0x0

    :try_start_4
    invoke-virtual {v2, v3, v6, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v3, v4

    :goto_2
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    if-eqz v2, :cond_4

    :try_start_6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    :cond_4
    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    :cond_5
    :goto_3
    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v4, v3

    :goto_4
    if-eqz v3, :cond_6

    :try_start_7
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    :cond_6
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    :cond_7
    :goto_5
    throw v0

    :catch_2
    move-exception v1

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v3, v2

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object v4, v3

    move-object v3, v2

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_3

    :catch_4
    move-exception v0

    move-object v2, v3

    goto :goto_2

    :catch_5
    move-exception v0

    move-object v2, v3

    move-object v3, v4

    goto :goto_2
.end method

.method private static b(Ljava/lang/String;)I
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_1

    const-string v0, "reverse_landscape"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    :goto_0
    return v0

    :cond_0
    const-string v0, "sensor_landscape"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic b(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/Emulator;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    return-object v0
.end method

.method private b(I)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->c:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".st"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method static synthetic b(Lcom/androidemu/n64/EmulatorActivity;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/EmulatorActivity;->m:Ljava/io/File;

    return-void
.end method

.method private b(Ljava/io/File;)V
    .locals 2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->loadState(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private b()Z
    .locals 5

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->l:Landroid/content/SharedPreferences;

    const-string v4, "enableExternalTextures"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/androidemu/n64/Emulator;->enableExternalTextures(Z)V

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/androidemu/n64/Emulator;->openRom(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const v2, 0x7f06000e

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :goto_0
    return v0

    :cond_0
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->b:Ljava/io/File;

    iget-object v4, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v4}, Lcom/androidemu/n64/Emulator;->getRomGoodName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->c:Ljava/io/File;

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->a()V

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->l:Landroid/content/SharedPreferences;

    const-string v3, "quickLoadOnStart"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->f()V

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method static synthetic c(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/bluez/a;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->k:Lcom/androidemu/n64/input/bluez/a;

    return-object v0
.end method

.method private c()V
    .locals 1

    iget-boolean v0, p0, Lcom/androidemu/n64/EmulatorActivity;->n:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/androidemu/n64/EmulatorActivity;->n:Z

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->d()V

    return-void

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private c(I)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v1, v0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0, p1, v1}, Lcom/androidemu/n64/Emulator;->enableController(IZ)V

    return-void

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/a;

    invoke-virtual {v0, p1}, Lcom/androidemu/n64/input/a;->a(I)Z

    move-result v0

    or-int/2addr v0, v1

    move v1, v0

    goto :goto_0
.end method

.method private c(Ljava/io/File;)V
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->saveState(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->m:Ljava/io/File;

    return-void
.end method

.method static synthetic d(Lcom/androidemu/n64/EmulatorActivity;)Landroid/os/Vibrator;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->g:Landroid/os/Vibrator;

    return-object v0
.end method

.method private d()V
    .locals 5

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->pause()V

    iget-boolean v0, p0, Lcom/androidemu/n64/EmulatorActivity;->n:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    iget v1, p0, Lcom/androidemu/n64/EmulatorActivity;->o:I

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setSpeed(I)V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    const/16 v1, 0xa

    invoke-virtual {v0, v4, v1}, Lcom/androidemu/n64/Emulator;->setFrameSkipping(ZI)V

    :goto_0
    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->resume()V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setSpeed(I)V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->l:Landroid/content/SharedPreferences;

    const-string v2, "maxFrameSkips"

    const/4 v3, 0x3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v4, v1}, Lcom/androidemu/n64/Emulator;->setFrameSkipping(ZI)V

    goto :goto_0
.end method

.method private d(Ljava/io/File;)V
    .locals 9

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v2, v7, v0}, Lcom/androidemu/n64/Emulator;->readScreen(Ljava/nio/ByteBuffer;[I)V

    aget v3, v0, v1

    const/4 v2, 0x1

    aget v4, v0, v2

    mul-int v2, v3, v4

    mul-int/lit8 v2, v2, 0x4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v5, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v5, v2, v0}, Lcom/androidemu/n64/Emulator;->readScreen(Ljava/nio/ByteBuffer;[I)V

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v2, 0x43480000    # 200.0f

    int-to-float v6, v3

    div-float/2addr v2, v6

    const/high16 v6, 0x43160000    # 150.0f

    int-to-float v8, v4

    div-float/2addr v6, v8

    invoke-virtual {v5, v2, v6}, Landroid/graphics/Matrix;->postScale(FF)Z

    move v2, v1

    move v6, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :try_start_0
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedOutputStream;->close()V

    :cond_0
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    move-object v1, v7

    :goto_1
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/BufferedOutputStream;->close()V

    :cond_1
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_1
.end method

.method static synthetic e(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/input/vkeypad/VKeypad;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    return-object v0
.end method

.method private e()Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->b(I)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic f(Lcom/androidemu/n64/EmulatorActivity;)Lcom/androidemu/n64/o;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->f:Lcom/androidemu/n64/o;

    return-object v0
.end method

.method private f()V
    .locals 1

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->e()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Ljava/io/File;)V

    return-void
.end method

.method static synthetic g(Lcom/androidemu/n64/EmulatorActivity;)Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->m:Ljava/io/File;

    return-object v0
.end method

.method private g()V
    .locals 1

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->e()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/4 v0, -0x1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    if-ne p2, v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Ljava/io/File;)V

    goto :goto_0

    :pswitch_1
    if-ne p2, v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->c(Ljava/io/File;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    const/16 v7, 0xb

    const/4 v1, 0x0

    const/4 v6, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->finish()V

    :goto_0
    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v7, :cond_1

    invoke-virtual {p0, v6}, Lcom/androidemu/n64/EmulatorActivity;->requestWindowFeature(I)Z

    :goto_1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->l:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->l:Landroid/content/SharedPreferences;

    invoke-interface {v2, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    invoke-static {}, Lcom/androidemu/n64/h;->c()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->b:Ljava/io/File;

    invoke-static {}, Lcom/androidemu/n64/h;->b()Ljava/io/File;

    move-result-object v0

    new-instance v3, Ljava/io/File;

    const-string v4, "mupen64plus.ini"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/androidemu/n64/EmulatorActivity;->a(Ljava/io/File;)Z

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-static {}, Lcom/androidemu/n64/h;->a()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/androidemu/n64/Emulator;->startup(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Cannot start emulator engine!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {p0}, Lcom/androidemu/n64/a/a;->a(Landroid/app/Activity;)Lcom/androidemu/n64/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    goto :goto_1

    :cond_2
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->g:Landroid/os/Vibrator;

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->u:Lcom/androidemu/n64/Emulator$RumbleCallback;

    invoke-virtual {v0, v3}, Lcom/androidemu/n64/Emulator;->setRumbleCallback(Lcom/androidemu/n64/Emulator$RumbleCallback;)V

    new-instance v0, Landroid/view/SurfaceView;

    invoke-direct {v0, p0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v3

    new-instance v4, Lcom/androidemu/n64/k;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/androidemu/n64/k;-><init>(Lcom/androidemu/n64/EmulatorActivity;Lcom/androidemu/n64/k;)V

    invoke-interface {v3, v4}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-virtual {v0, v6}, Landroid/view/SurfaceView;->setKeepScreenOn(Z)V

    invoke-virtual {v0, v6}, Landroid/view/SurfaceView;->setFocusableInTouchMode(Z)V

    invoke-virtual {v0}, Landroid/view/SurfaceView;->requestFocus()Z

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->setContentView(Landroid/view/View;)V

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    iget-object v4, p0, Lcom/androidemu/n64/EmulatorActivity;->e:Landroid/view/View;

    invoke-virtual {v3, v4}, Lcom/androidemu/n64/a/a;->b(Landroid/view/View;)V

    :cond_3
    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    new-instance v4, Lcom/androidemu/n64/input/h;

    iget-object v5, p0, Lcom/androidemu/n64/EmulatorActivity;->t:Lcom/androidemu/n64/input/b;

    invoke-direct {v4, v0, v5}, Lcom/androidemu/n64/input/h;-><init>(Landroid/view/View;Lcom/androidemu/n64/input/b;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0}, Lcom/androidemu/n64/input/bluez/a;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Lcom/androidemu/n64/input/bluez/a;

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->t:Lcom/androidemu/n64/input/b;

    invoke-direct {v0, p0, v3}, Lcom/androidemu/n64/input/bluez/a;-><init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->k:Lcom/androidemu/n64/input/bluez/a;

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/androidemu/n64/EmulatorActivity;->k:Lcom/androidemu/n64/input/bluez/a;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    const/16 v0, 0x11

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, "fullScreenMode"

    aput-object v0, v3, v1

    const-string v0, "screenOrientation"

    aput-object v0, v3, v6

    const/4 v0, 0x2

    const-string v4, "stretchToFit"

    aput-object v4, v3, v0

    const/4 v0, 0x3

    const-string v4, "maxFrameSkips"

    aput-object v4, v3, v0

    const/4 v0, 0x4

    const-string v4, "enableFog"

    aput-object v4, v3, v0

    const/4 v0, 0x5

    const-string v4, "enableSound"

    aput-object v4, v3, v0

    const/4 v0, 0x6

    const-string v4, "soundVolume"

    aput-object v4, v3, v0

    const/4 v0, 0x7

    const-string v4, "useSensor"

    aput-object v4, v3, v0

    const/16 v0, 0x8

    const-string v4, "sensorSensitivity"

    aput-object v4, v3, v0

    const/16 v0, 0x9

    const-string v4, "enableVKeypad"

    aput-object v4, v3, v0

    const/16 v0, 0xa

    const-string v4, "enableRumble"

    aput-object v4, v3, v0

    const-string v0, "useInputMethod"

    aput-object v0, v3, v7

    const/16 v0, 0xc

    const-string v4, "fastForwardSpeed"

    aput-object v4, v3, v0

    const/16 v0, 0xd

    const-string v4, "quickLoadKey"

    aput-object v4, v3, v0

    const/16 v0, 0xe

    const-string v4, "quickSaveKey"

    aput-object v4, v3, v0

    const/16 v0, 0xf

    const-string v4, "fastForwardKey"

    aput-object v4, v3, v0

    const/16 v0, 0x10

    const-string v4, "gameSharkKey"

    aput-object v4, v3, v0

    array-length v4, v3

    move v0, v1

    :goto_2
    if-lt v0, v4, :cond_5

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->b()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->finish()V

    goto/16 :goto_0

    :cond_5
    aget-object v1, v3, v0

    invoke-virtual {p0, v2, v1}, Lcom/androidemu/n64/EmulatorActivity;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/androidemu/n64/EmulatorService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.androidemu.actions.FOREGROUND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto/16 :goto_0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f070000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->d:Lcom/androidemu/n64/a/a;

    if-nez v0, :cond_0

    const v0, 0x7f080016

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    const v0, 0x7f080017

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onDestroy()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->closeRom()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->shutdown()V

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/androidemu/n64/EmulatorService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x1

    iget v1, p0, Lcom/androidemu/n64/EmulatorActivity;->s:I

    if-ne p1, v1, :cond_1

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v1, v0}, Lcom/androidemu/n64/Emulator;->setGSButton(Z)V

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    const/16 v1, 0x1b

    if-eq p1, v1, :cond_0

    const/16 v1, 0x54

    if-eq p1, v1, :cond_0

    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    iget v0, p0, Lcom/androidemu/n64/EmulatorActivity;->s:I

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setGSButton(Z)V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/io/File;->compareTo(Ljava/io/File;)I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/androidemu/n64/EmulatorActivity;->setIntent(Landroid/content/Intent;)V

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->b()Z

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    const/4 v0, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_0
    return v0

    :pswitch_0
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/androidemu/n64/EmulatorSettings;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/androidemu/n64/EmulatorActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_1
    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v1}, Lcom/androidemu/n64/Emulator;->reset()V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->c()V

    goto :goto_0

    :pswitch_3
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/androidemu/n64/CheatsActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/androidemu/n64/EmulatorActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->f()V

    goto :goto_0

    :pswitch_5
    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->g()V

    goto :goto_0

    :pswitch_6
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/androidemu/n64/EmulatorActivity;->a(Z)V

    goto :goto_0

    :pswitch_7
    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->a(Z)V

    goto :goto_0

    :pswitch_8
    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->finish()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x7f080016
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_8
    .end packed-switch
.end method

.method protected onPause()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->pause()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/a;

    invoke-virtual {v0}, Lcom/androidemu/n64/input/a;->b()V

    goto :goto_0
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->pause()V

    const v0, 0x7f08001b

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iget-boolean v0, p0, Lcom/androidemu/n64/EmulatorActivity;->n:Z

    if-eqz v0, :cond_0

    const v0, 0x7f06000c

    :goto_0
    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    const/4 v0, 0x1

    return v0

    :cond_0
    const v0, 0x7f06000b

    goto :goto_0
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/input/a;

    invoke-virtual {v0}, Lcom/androidemu/n64/input/a;->a()V

    goto :goto_0
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 6

    const/high16 v2, 0x20000

    const/4 v0, 0x3

    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v1, 0x0

    const-string v3, "stretchToFit"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setStretchVideo(Z)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v3, "maxFrameSkips"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-boolean v1, p0, Lcom/androidemu/n64/EmulatorActivity;->n:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v1, v4, v0}, Lcom/androidemu/n64/Emulator;->setFrameSkipping(ZI)V

    goto :goto_0

    :cond_2
    const-string v3, "enableFog"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->enableFog(Z)V

    goto :goto_0

    :cond_3
    const-string v3, "enableSound"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v2, v1}, Lcom/androidemu/n64/Emulator;->enableSound(Z)V

    if-eqz v1, :cond_4

    :goto_1
    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->setVolumeControlStream(I)V

    goto :goto_0

    :cond_4
    const/high16 v0, -0x80000000

    goto :goto_1

    :cond_5
    const-string v0, "soundVolume"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    const/16 v1, 0x64

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->setSoundVolume(I)V

    goto :goto_0

    :cond_6
    const-string v0, "useSensor"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "analog_stick"

    invoke-interface {p1, p2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v5, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    if-nez v0, :cond_0

    new-instance v0, Lcom/androidemu/n64/input/m;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->t:Lcom/androidemu/n64/input/b;

    invoke-direct {v0, p0, v1}, Lcom/androidemu/n64/input/m;-><init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_8
    const-string v0, "sensorSensitivity"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->j:Lcom/androidemu/n64/input/m;

    const/4 v1, 0x7

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/input/m;->c(I)V

    goto/16 :goto_0

    :cond_9
    const-string v0, "enableVKeypad"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p1, p2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-virtual {v0}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->c()V

    iput-object v5, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    goto/16 :goto_0

    :cond_a
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    if-nez v0, :cond_0

    new-instance v0, Lcom/androidemu/n64/input/vkeypad/VKeypad;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->e:Landroid/view/View;

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->t:Lcom/androidemu/n64/input/b;

    invoke-direct {v0, v1, v2}, Lcom/androidemu/n64/input/vkeypad/VKeypad;-><init>(Landroid/view/View;Lcom/androidemu/n64/input/b;)V

    iput-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->h:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_b
    const-string v0, "enableRumble"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->i:Lcom/androidemu/n64/input/vkeypad/VKeypad;

    invoke-virtual {v2, v4}, Lcom/androidemu/n64/input/vkeypad/VKeypad;->a(Z)V

    :cond_c
    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v2, v1, v0}, Lcom/androidemu/n64/Emulator;->enableRumble(IZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_d
    const-string v0, "fullScreenMode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const-string v1, "fullScreenMode"

    invoke-interface {p1, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_e

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit16 v1, v1, 0x400

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :goto_3
    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    goto/16 :goto_0

    :cond_e
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    goto :goto_3

    :cond_f
    const-string v0, "screenOrientation"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p1, p2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/androidemu/n64/EmulatorActivity;->b(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->setRequestedOrientation(I)V

    goto/16 :goto_0

    :cond_10
    const-string v0, "useInputMethod"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/androidemu/n64/EmulatorActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_11

    move v0, v1

    :goto_4
    invoke-virtual {v3, v0, v2}, Landroid/view/Window;->setFlags(II)V

    goto/16 :goto_0

    :cond_11
    move v0, v2

    goto :goto_4

    :cond_12
    const-string v0, "fastForwardSpeed"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/16 v0, 0xfa

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/EmulatorActivity;->o:I

    iget-boolean v0, p0, Lcom/androidemu/n64/EmulatorActivity;->n:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/androidemu/n64/EmulatorActivity;->d()V

    goto/16 :goto_0

    :cond_13
    const-string v0, "quickLoadKey"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/EmulatorActivity;->p:I

    goto/16 :goto_0

    :cond_14
    const-string v0, "quickSaveKey"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/EmulatorActivity;->q:I

    goto/16 :goto_0

    :cond_15
    const-string v0, "fastForwardKey"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/EmulatorActivity;->r:I

    goto/16 :goto_0

    :cond_16
    const-string v0, "gameSharkKey"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/androidemu/n64/EmulatorActivity;->s:I

    goto/16 :goto_0
.end method

.method protected onStart()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/androidemu/n64/EmulatorActivity;->c(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->resume()V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->pause()V

    iget-object v0, p0, Lcom/androidemu/n64/EmulatorActivity;->g:Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    goto :goto_0
.end method
