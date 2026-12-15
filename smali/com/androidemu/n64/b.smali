.class Lcom/androidemu/n64/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/CheatsActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/CheatsActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/b;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 2

    iget-object v0, p0, Lcom/androidemu/n64/b;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/androidemu/n64/e;

    iget-object v1, v0, Lcom/androidemu/n64/e;->b:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/androidemu/n64/e;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/androidemu/n64/b;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v1, v0}, Lcom/androidemu/n64/CheatsActivity;->b(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V

    const/4 v0, 0x1

    goto :goto_0
.end method
