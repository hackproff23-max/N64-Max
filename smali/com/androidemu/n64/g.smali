.class Lcom/androidemu/n64/g;
.super Landroid/os/AsyncTask;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/CheatsActivity;

.field private b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/androidemu/n64/CheatsActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const v0, 0x1020004

    invoke-virtual {p1, v0}, Lcom/androidemu/n64/CheatsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/androidemu/n64/g;->b:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 6

    const/4 v2, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-virtual {v0}, Lcom/androidemu/n64/CheatsActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mupencheat.txt"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    :try_start_1
    iget-object v0, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    iget-object v3, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v3}, Lcom/androidemu/n64/CheatsActivity;->c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v3

    invoke-virtual {v3}, Lcom/androidemu/n64/Emulator;->getRomCrc()J

    move-result-wide v3

    iget-object v5, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v5}, Lcom/androidemu/n64/CheatsActivity;->c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v5

    invoke-virtual {v5}, Lcom/androidemu/n64/Emulator;->getRomCountry()I

    move-result v5

    invoke-static {v1, v3, v4, v5}, Lcom/androidemu/n64/CheatsActivity;->a(Ljava/io/InputStream;JI)Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Ljava/util/ArrayList;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    new-instance v1, Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, v1}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Ljava/util/ArrayList;)V

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->d(Lcom/androidemu/n64/CheatsActivity;)V

    return-object v2

    :catchall_0
    move-exception v0

    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_2
    throw v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_1
.end method

.method protected a(Ljava/lang/Void;)V
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/androidemu/n64/g;->b:Landroid/widget/TextView;

    const v2, 0x7f060070

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v1}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    const/high16 v2, 0x7f080000

    invoke-virtual {v1, v2}, Lcom/androidemu/n64/CheatsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    new-instance v2, Lcom/androidemu/n64/f;

    iget-object v3, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/androidemu/n64/f;-><init>(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/f;)V

    invoke-static {v1, v2}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Landroid/widget/BaseAdapter;)V

    iget-object v1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    iget-object v2, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v2}, Lcom/androidemu/n64/CheatsActivity;->b(Lcom/androidemu/n64/CheatsActivity;)Landroid/widget/BaseAdapter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/androidemu/n64/CheatsActivity;->setListAdapter(Landroid/widget/ListAdapter;)V

    iget-object v1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-virtual {v1}, Lcom/androidemu/n64/CheatsActivity;->getListView()Landroid/widget/ListView;

    move-result-object v2

    iget-object v1, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v1}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/androidemu/n64/g;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/e;

    iget v4, v0, Lcom/androidemu/n64/e;->d:I

    if-gez v4, :cond_2

    iget v0, v0, Lcom/androidemu/n64/e;->e:I

    if-nez v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {v2, v1, v0}, Landroid/widget/ListView;->setItemChecked(IZ)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method protected varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/androidemu/n64/g;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/androidemu/n64/g;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/g;->b:Landroid/widget/TextView;

    const v1, 0x7f06006f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method
