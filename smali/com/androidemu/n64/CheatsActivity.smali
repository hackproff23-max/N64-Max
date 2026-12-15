.class public Lcom/androidemu/n64/CheatsActivity;
.super Landroid/app/ListActivity;


# instance fields
.field private final a:Lcom/androidemu/n64/Emulator;

.field private final b:Ljava/io/File;

.field private c:Landroid/widget/BaseAdapter;

.field private d:Ljava/util/ArrayList;

.field private e:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    invoke-static {}, Lcom/androidemu/n64/Emulator;->a()Lcom/androidemu/n64/Emulator;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->a:Lcom/androidemu/n64/Emulator;

    iget-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->a:Lcom/androidemu/n64/Emulator;

    invoke-virtual {v0}, Lcom/androidemu/n64/Emulator;->getRomGoodName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->a(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->b:Ljava/io/File;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/androidemu/n64/h;->d()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ".cht"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->d:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic a(Ljava/io/InputStream;JI)Ljava/util/ArrayList;
    .locals 1

    invoke-static {p0, p1, p2, p3}, Lcom/androidemu/n64/CheatsActivity;->b(Ljava/io/InputStream;JI)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method private a()V
    .locals 5

    const/4 v2, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/androidemu/n64/CheatsActivity;->b:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    const-string v0, "UTF-8"

    invoke-interface {v2, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v0

    :goto_0
    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    :goto_1
    return-void

    :cond_1
    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    :try_start_3
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "cheat"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    const-string v3, "name"

    invoke-interface {v2, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    const-string v4, "option"

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0}, Lcom/androidemu/n64/CheatsActivity;->b(Ljava/lang/String;)Lcom/androidemu/n64/e;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0, v3}, Lcom/androidemu/n64/e;->a(Ljava/lang/String;)V

    :cond_2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v2

    :goto_2
    if-eqz v1, :cond_3

    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    :cond_3
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_2
.end method

.method static synthetic a(Lcom/androidemu/n64/CheatsActivity;Landroid/widget/BaseAdapter;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/CheatsActivity;->c:Landroid/widget/BaseAdapter;

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/CheatsActivity;->b(Lcom/androidemu/n64/e;)V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/CheatsActivity;Ljava/util/ArrayList;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/CheatsActivity;->d:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/CheatsActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/androidemu/n64/CheatsActivity;->e:Z

    return-void
.end method

.method private a(Lcom/androidemu/n64/e;)V
    .locals 3

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f060004

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x108009b

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p1, Lcom/androidemu/n64/e;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static a(Ljava/util/ArrayList;Lcom/androidemu/n64/e;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 6

    const/4 v2, 0x0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [J

    iput-object v0, p1, Lcom/androidemu/n64/e;->c:[J

    move v1, v2

    :goto_1
    iget-object v0, p1, Lcom/androidemu/n64/e;->c:[J

    array-length v0, v0

    if-lt v1, v0, :cond_3

    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p1, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    iget-object v0, p1, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    :cond_1
    invoke-virtual {p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p1, Lcom/androidemu/n64/e;->g:[I

    :goto_2
    iget-object v0, p1, Lcom/androidemu/n64/e;->g:[I

    array-length v0, v0

    if-lt v2, v0, :cond_4

    :cond_2
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object v3, p1, Lcom/androidemu/n64/e;->c:[J

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    aput-wide v4, v3, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_4
    iget-object v1, p1, Lcom/androidemu/n64/e;->g:[I

    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aput v0, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method private static a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/androidemu/n64/e;Ljava/lang/String;I)V
    .locals 6

    const/16 v5, 0x22

    :goto_0
    const/16 v0, 0x3a

    invoke-virtual {p3, v0, p4}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v1, p4, 0x4

    invoke-virtual {p3, p4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p3, v5, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_2

    new-instance v0, Ljava/lang/NumberFormatException;

    invoke-direct {v0}, Ljava/lang/NumberFormatException;-><init>()V

    throw v0

    :cond_2
    const/4 v0, 0x0

    move v2, v0

    move v0, v1

    :goto_1
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p3, v5, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_4

    :cond_3
    if-gez v0, :cond_5

    new-instance v0, Ljava/lang/NumberFormatException;

    invoke-direct {v0}, Ljava/lang/NumberFormatException;-><init>()V

    throw v0

    :cond_4
    add-int/lit8 v3, v0, -0x1

    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    if-eqz v2, :cond_6

    const-string v2, "\\\""

    const-string v3, "\""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    :cond_6
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x2c

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 p4, v0, 0x1

    goto :goto_0
.end method

.method static synthetic b(Lcom/androidemu/n64/CheatsActivity;)Landroid/widget/BaseAdapter;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->c:Landroid/widget/BaseAdapter;

    return-object v0
.end method

.method private b(Ljava/lang/String;)Lcom/androidemu/n64/e;
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/e;

    iget-object v2, v0, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0
.end method

.method private static b(Ljava/io/InputStream;JI)Ljava/util/ArrayList;
    .locals 13

    const-string v0, "%08X-%08X-C:%X"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/16 v3, 0x20

    ushr-long v3, p1, v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-wide v3, 0xffffffffL

    and-long/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v1, 0x0

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    new-instance v7, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v7, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :cond_0
    :goto_0
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    :cond_1
    if-eqz v0, :cond_2

    invoke-static {v1, v0, v4, v5, v6}, Lcom/androidemu/n64/CheatsActivity;->a(Ljava/util/ArrayList;Lcom/androidemu/n64/e;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_2
    return-object v1

    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "#"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "//"

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "crc "

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v1, :cond_1

    const/4 v2, 0x4

    invoke-virtual {v8, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_0

    :cond_4
    if-eqz v1, :cond_0

    const-string v2, "cn "

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v0, :cond_5

    invoke-static {v1, v0, v4, v5, v6}, Lcom/androidemu/n64/CheatsActivity;->a(Ljava/util/ArrayList;Lcom/androidemu/n64/e;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    :cond_5
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    new-instance v0, Lcom/androidemu/n64/e;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/androidemu/n64/e;-><init>(Lcom/androidemu/n64/e;)V

    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    goto :goto_0

    :cond_6
    if-eqz v0, :cond_0

    const-string v2, "cd "

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/4 v2, 0x3

    invoke-virtual {v8, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/androidemu/n64/e;->b:Ljava/lang/String;

    goto :goto_0

    :cond_7
    const/4 v2, 0x0

    const/16 v9, 0x8

    :try_start_0
    invoke-virtual {v8, v2, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v9, 0x10

    invoke-static {v2, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v9

    const/4 v2, 0x0

    const/16 v11, 0x9

    const/16 v12, 0xd

    invoke-virtual {v8, v11, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    const-string v12, "????"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_8

    const/16 v2, 0x10

    invoke-static {v11, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    :goto_1
    int-to-long v11, v2

    const/16 v2, 0x20

    shl-long/2addr v11, v2

    or-long v8, v9, v11

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v2

    const-string v2, "Cheats"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Error parsing cheat code: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto/16 :goto_0

    :cond_8
    :try_start_1
    iget v11, v0, Lcom/androidemu/n64/e;->d:I

    const/4 v12, -0x1

    if-eq v11, v12, :cond_9

    new-instance v2, Ljava/lang/NumberFormatException;

    invoke-direct {v2}, Ljava/lang/NumberFormatException;-><init>()V

    throw v2

    :cond_9
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    iput v11, v0, Lcom/androidemu/n64/e;->d:I

    const/16 v11, 0xe

    invoke-static {v5, v6, v0, v8, v11}, Lcom/androidemu/n64/CheatsActivity;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/androidemu/n64/e;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method private b()V
    .locals 11

    const/4 v4, 0x0

    const/4 v2, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/androidemu/n64/CheatsActivity;->b:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v5

    :try_start_2
    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v2, 0x1

    invoke-interface {v5, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    :try_start_3
    const-string v0, "UTF-8"

    invoke-interface {v5, v1, v0}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-interface {v5, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v0, 0x0

    const-string v2, "cheats"

    invoke-interface {v5, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    const-string v2, "cheats"

    invoke-interface {v5, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_1
    :goto_2
    return-void

    :cond_2
    :try_start_5
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/e;

    iget v2, v0, Lcom/androidemu/n64/e;->e:I

    if-ltz v2, :cond_0

    const/4 v2, 0x0

    const-string v3, "cheat"

    invoke-interface {v5, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v2, 0x0

    const-string v3, "name"

    iget-object v7, v0, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    invoke-interface {v5, v2, v3, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    iget-object v2, v0, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    const-string v3, "option"

    iget-object v7, v0, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    iget v8, v0, Lcom/androidemu/n64/e;->e:I

    aget-object v7, v7, v8

    invoke-interface {v5, v2, v3, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_3
    move v3, v4

    :goto_3
    iget-object v2, v0, Lcom/androidemu/n64/e;->c:[J

    array-length v2, v2

    if-lt v3, v2, :cond_5

    const/4 v0, 0x0

    const-string v2, "cheat"

    invoke-interface {v5, v0, v2}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_4
    if-eqz v1, :cond_4

    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedOutputStream;->close()V

    :cond_4
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    :cond_5
    :try_start_7
    iget-object v2, v0, Lcom/androidemu/n64/e;->c:[J

    aget-wide v7, v2, v3

    const-wide/16 v9, -0x1

    and-long/2addr v7, v9

    long-to-int v7, v7

    iget-object v2, v0, Lcom/androidemu/n64/e;->c:[J

    aget-wide v8, v2, v3

    const/16 v2, 0x20

    shr-long/2addr v8, v2

    long-to-int v2, v8

    iget v8, v0, Lcom/androidemu/n64/e;->d:I

    if-ne v8, v3, :cond_6

    iget-object v2, v0, Lcom/androidemu/n64/e;->g:[I

    iget v8, v0, Lcom/androidemu/n64/e;->e:I

    aget v2, v2, v8

    :cond_6
    const/4 v8, 0x0

    const-string v9, "code"

    invoke-interface {v5, v8, v9}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const-string v8, "%08X %04X"

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v9, v10

    const/4 v7, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v9, v7

    invoke-static {v8, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v2, 0x0

    const-string v7, "code"

    invoke-interface {v5, v2, v7}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v1, v2

    goto :goto_4

    :catch_1
    move-exception v0

    goto/16 :goto_0
.end method

.method static synthetic b(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/e;)V

    return-void
.end method

.method private b(Lcom/androidemu/n64/e;)V
    .locals 5

    new-instance v0, Lcom/androidemu/n64/c;

    invoke-direct {v0, p0, p1}, Lcom/androidemu/n64/c;-><init>(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V

    new-instance v1, Lcom/androidemu/n64/d;

    invoke-direct {v1, p0, p1}, Lcom/androidemu/n64/d;-><init>(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f060005

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    iget-object v3, p1, Lcom/androidemu/n64/e;->f:[Ljava/lang/String;

    iget v4, p1, Lcom/androidemu/n64/e;->e:I

    invoke-virtual {v2, v3, v4, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v2, 0x7f060072

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/CheatsActivity;->a:Lcom/androidemu/n64/Emulator;

    return-object v0
.end method

.method static synthetic d(Lcom/androidemu/n64/CheatsActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/CheatsActivity;->a()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    const/high16 v0, 0x7f030000

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/CheatsActivity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/androidemu/n64/CheatsActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    new-instance v1, Lcom/androidemu/n64/a;

    invoke-direct {v1, p0}, Lcom/androidemu/n64/a;-><init>(Lcom/androidemu/n64/CheatsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v1, Lcom/androidemu/n64/b;

    invoke-direct {v1, p0}, Lcom/androidemu/n64/b;-><init>(Lcom/androidemu/n64/CheatsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    new-instance v0, Lcom/androidemu/n64/g;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/g;-><init>(Lcom/androidemu/n64/CheatsActivity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/g;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected onPause()V
    .locals 1

    invoke-super {p0}, Landroid/app/ListActivity;->onPause()V

    iget-boolean v0, p0, Lcom/androidemu/n64/CheatsActivity;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/androidemu/n64/CheatsActivity;->e:Z

    invoke-direct {p0}, Lcom/androidemu/n64/CheatsActivity;->b()V

    :cond_0
    return-void
.end method
