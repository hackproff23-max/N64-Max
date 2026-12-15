.class Lcom/androidemu/n64/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/CheatsActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/CheatsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4

    iget-object v0, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/e;

    iget v1, v0, Lcom/androidemu/n64/e;->d:I

    if-ltz v1, :cond_0

    iget-object v1, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v1, v0}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V

    :goto_0
    return-void

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-virtual {v1}, Lcom/androidemu/n64/CheatsActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/widget/ListView;->isItemChecked(I)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    :goto_1
    iput v1, v0, Lcom/androidemu/n64/e;->e:I

    iget-object v1, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Z)V

    if-eqz v2, :cond_2

    iget-object v1, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v1}, Lcom/androidemu/n64/CheatsActivity;->c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v1

    iget-object v2, v0, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    iget-object v0, v0, Lcom/androidemu/n64/e;->c:[J

    invoke-virtual {v1, v2, v0}, Lcom/androidemu/n64/Emulator;->addCheat(Ljava/lang/String;[J)V

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/androidemu/n64/a;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v1}, Lcom/androidemu/n64/CheatsActivity;->c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v1

    iget-object v0, v0, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/androidemu/n64/Emulator;->deleteCheat(Ljava/lang/String;)V

    goto :goto_0
.end method
