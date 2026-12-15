.class Lcom/androidemu/n64/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/CheatsActivity;

.field private final synthetic b:Lcom/androidemu/n64/e;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/d;->a:Lcom/androidemu/n64/CheatsActivity;

    iput-object p2, p0, Lcom/androidemu/n64/d;->b:Lcom/androidemu/n64/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 v2, -0x1

    iget-object v0, p0, Lcom/androidemu/n64/d;->b:Lcom/androidemu/n64/e;

    iget v0, v0, Lcom/androidemu/n64/e;->e:I

    if-eq v0, v2, :cond_0

    iget-object v0, p0, Lcom/androidemu/n64/d;->a:Lcom/androidemu/n64/CheatsActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Z)V

    iget-object v0, p0, Lcom/androidemu/n64/d;->b:Lcom/androidemu/n64/e;

    iput v2, v0, Lcom/androidemu/n64/e;->e:I

    iget-object v0, p0, Lcom/androidemu/n64/d;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->b(Lcom/androidemu/n64/CheatsActivity;)Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/androidemu/n64/d;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/d;->b:Lcom/androidemu/n64/e;

    iget-object v1, v1, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/androidemu/n64/Emulator;->deleteCheat(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
