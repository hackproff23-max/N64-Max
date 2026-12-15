.class public Lcom/androidemu/n64/input/KeyProfilesActivity;
.super Landroid/app/ListActivity;


# static fields
.field private static a:I

.field private static b:Z


# instance fields
.field private c:[Ljava/lang/String;

.field private d:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    return-void
.end method

.method static synthetic a()I
    .locals 1

    sget v0, Lcom/androidemu/n64/input/KeyProfilesActivity;->a:I

    return v0
.end method

.method private static a([Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-lt v0, v1, :cond_1

    const/4 v0, -0x1

    :cond_0
    return v0

    :cond_1
    aget-object v1, p0, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private a(I)Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "keyprofile-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/androidemu/n64/h;->d()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private static a(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    const-string v0, "UTF-8"

    invoke-interface {v3, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v0

    :goto_0
    const/4 v4, 0x1

    if-ne v0, v4, :cond_3

    :cond_0
    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_1
    :goto_1
    move-object v0, v1

    :cond_2
    :goto_2
    return-object v0

    :cond_3
    const/4 v4, 0x2

    if-ne v0, v4, :cond_4

    :try_start_3
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v4, "key-profile"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v4, "name"

    invoke-interface {v3, v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result-object v0

    if-eqz v2, :cond_2

    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_4
    :try_start_5
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-result v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v1

    :goto_3
    if-eqz v2, :cond_5

    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    :cond_5
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catchall_1
    move-exception v0

    goto :goto_3
.end method

.method private a(IZ)V
    .locals 1

    sput p1, Lcom/androidemu/n64/input/KeyProfilesActivity;->a:I

    sput-boolean p2, Lcom/androidemu/n64/input/KeyProfilesActivity;->b:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->showDialog(I)V

    return-void
.end method

.method static synthetic a(Lcom/androidemu/n64/input/KeyProfilesActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->d(I)V

    return-void
.end method

.method private static a(Ljava/io/File;Ljava/lang/String;[I)Z
    .locals 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v3, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v4

    :try_start_2
    const-string v3, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v5, 0x1

    invoke-interface {v4, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    :try_start_3
    const-string v3, "UTF-8"

    invoke-interface {v4, v2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-interface {v4, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/4 v3, 0x0

    const-string v5, "key-profile"

    invoke-interface {v4, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    const-string v5, "name"

    invoke-interface {v4, v3, v5, p1}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    :cond_0
    sget-object v5, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    move v3, v1

    :goto_1
    array-length v6, v5

    if-lt v3, v6, :cond_2

    const/4 v3, 0x0

    const-string v5, "key-profile"

    invoke-interface {v4, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v2, :cond_1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_1
    :goto_2
    return v0

    :cond_2
    const/4 v6, 0x0

    :try_start_5
    const-string v7, "key"

    invoke-interface {v4, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v6, 0x0

    const-string v7, "name"

    aget-object v8, v5, v3

    invoke-interface {v4, v6, v7, v8}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    aget v6, p2, v3

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v6, 0x0

    const-string v7, "key"

    invoke-interface {v4, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v3

    :goto_3
    if-eqz v2, :cond_3

    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    :cond_3
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v3

    goto :goto_0
.end method

.method static synthetic a(Lcom/androidemu/n64/input/KeyProfilesActivity;)[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    return-object v0
.end method

.method private b(I)Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    const v0, 0x7f060069

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    add-int/lit8 v3, p1, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/KeyProfilesActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->c()V

    return-void
.end method

.method static synthetic b()Z
    .locals 1

    sget-boolean v0, Lcom/androidemu/n64/input/KeyProfilesActivity;->b:Z

    return v0
.end method

.method static synthetic b(Lcom/androidemu/n64/input/KeyProfilesActivity;I)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->e(I)Z

    move-result v0

    return v0
.end method

.method private static b(Ljava/io/File;)[I
    .locals 7

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    const-string v0, "UTF-8"

    invoke-interface {v4, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    sget-object v5, Lcom/androidemu/n64/input/KeyMappingSettings;->d:[Ljava/lang/String;

    array-length v0, v5

    new-array v0, v0, [I

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v3

    :goto_0
    const/4 v6, 0x1

    if-ne v3, v6, :cond_1

    if-eqz v2, :cond_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    :goto_1
    return-object v0

    :cond_1
    const/4 v6, 0x2

    if-ne v3, v6, :cond_2

    :try_start_3
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v6, "key"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    const-string v6, "name"

    invoke-interface {v4, v3, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a([Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result v3

    if-ltz v3, :cond_2

    :try_start_4
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aput v6, v0, v3
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_2
    :goto_2
    :try_start_5
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-result v3

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v1

    :goto_3
    if-eqz v2, :cond_3

    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    :cond_3
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v3

    goto :goto_2
.end method

.method private c()V
    .locals 3

    iget-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    array-length v2, v2

    if-lt v0, v2, :cond_0

    new-instance v0, Landroid/widget/ArrayAdapter;

    const v2, 0x1090003

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private c(I)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(I)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b(Ljava/io/File;)[I

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "key-values"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const/4 v0, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->finish()V

    :cond_0
    return-void
.end method

.method private d(I)V
    .locals 4

    const/4 v3, 0x0

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(I)Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    aget-object v1, v1, p1

    iget-object v2, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->d:[I

    invoke-static {v0, v1, v2}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(Ljava/io/File;Ljava/lang/String;[I)Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f06006e

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/androidemu/n64/input/KeyProfilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->setResult(I)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->finish()V

    goto :goto_0
.end method

.method private e(I)Z
    .locals 3

    invoke-direct {p0, p1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(I)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b(Ljava/io/File;)[I

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v2, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-static {v0, v2, v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(Ljava/io/File;Ljava/lang/String;[I)Z

    move-result v0

    goto :goto_0
.end method


# virtual methods
.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    const/4 v1, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/app/ListActivity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :goto_0
    return v0

    :pswitch_0
    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(IZ)V

    move v0, v1

    goto :goto_0

    :pswitch_1
    iget v2, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-direct {p0, v2}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    const/4 v3, 0x0

    aput-object v3, v2, v0

    invoke-direct {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->c()V

    :cond_0
    move v0, v1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "key-values"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->d:[I

    iget-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->d:[I

    if-nez v0, :cond_0

    const v0, 0x7f06006a

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->setTitle(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnCreateContextMenuListener(Landroid/view/View$OnCreateContextMenuListener;)V

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    array-length v1, v1

    if-lt v0, v1, :cond_1

    invoke-direct {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->c()V

    return-void

    :cond_0
    const v0, 0x7f06006b

    invoke-virtual {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->setTitle(I)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    check-cast p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    const v0, 0x7f060069

    new-array v1, v4, [Ljava/lang/Object;

    iget v2, p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/ContextMenu;->setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/ContextMenu;

    iget v0, p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-direct {p0, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(I)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f06006c

    invoke-interface {p1, v3, v4, v3, v0}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    const/4 v0, 0x2

    const v1, 0x7f06006d

    invoke-interface {p1, v3, v0, v3, v1}, Landroid/view/ContextMenu;->add(IIII)Landroid/view/MenuItem;

    :cond_0
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 5

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    :goto_0
    return-object v0

    :pswitch_0
    new-instance v0, Lcom/androidemu/n64/input/g;

    invoke-direct {v0, p0}, Lcom/androidemu/n64/input/g;-><init>(Lcom/androidemu/n64/input/KeyProfilesActivity;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f06006c

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f030006

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x104000a

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method protected onListItemClick(Landroid/widget/ListView;Landroid/view/View;IJ)V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->d:[I

    if-nez v0, :cond_0

    invoke-direct {p0, p3}, Lcom/androidemu/n64/input/KeyProfilesActivity;->c(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    aget-object v0, v0, p3

    if-nez v0, :cond_1

    const/4 v0, 0x1

    invoke-direct {p0, p3, v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(IZ)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p3}, Lcom/androidemu/n64/input/KeyProfilesActivity;->d(I)V

    goto :goto_0
.end method

.method protected onPrepareDialog(ILandroid/app/Dialog;)V
    .locals 3

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    const v0, 0x7f080011

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/androidemu/n64/input/KeyProfilesActivity;->c:[Ljava/lang/String;

    sget v2, Lcom/androidemu/n64/input/KeyProfilesActivity;->a:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
