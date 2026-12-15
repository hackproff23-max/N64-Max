.class Lcom/androidemu/n64/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/CheatsActivity;

.field private final synthetic b:Lcom/androidemu/n64/e;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/CheatsActivity;Lcom/androidemu/n64/e;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/c;->a:Lcom/androidemu/n64/CheatsActivity;

    iput-object p2, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object v0, p0, Lcom/androidemu/n64/c;->a:Lcom/androidemu/n64/CheatsActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/androidemu/n64/CheatsActivity;->a(Lcom/androidemu/n64/CheatsActivity;Z)V

    iget-object v0, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iput p2, v0, Lcom/androidemu/n64/e;->e:I

    iget-object v0, p0, Lcom/androidemu/n64/c;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->b(Lcom/androidemu/n64/CheatsActivity;)Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget-object v0, v0, Lcom/androidemu/n64/e;->c:[J

    iget-object v1, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget v1, v1, Lcom/androidemu/n64/e;->d:I

    iget-object v2, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget-object v2, v2, Lcom/androidemu/n64/e;->c:[J

    iget-object v3, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget v3, v3, Lcom/androidemu/n64/e;->d:I

    aget-wide v2, v2, v3

    const-wide/16 v4, -0x1

    and-long/2addr v2, v4

    iget-object v4, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget-object v4, v4, Lcom/androidemu/n64/e;->g:[I

    aget v4, v4, p2

    int-to-long v4, v4

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    aput-wide v2, v0, v1

    iget-object v0, p0, Lcom/androidemu/n64/c;->a:Lcom/androidemu/n64/CheatsActivity;

    invoke-static {v0}, Lcom/androidemu/n64/CheatsActivity;->c(Lcom/androidemu/n64/CheatsActivity;)Lcom/androidemu/n64/Emulator;

    move-result-object v0

    iget-object v1, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget-object v1, v1, Lcom/androidemu/n64/e;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/androidemu/n64/c;->b:Lcom/androidemu/n64/e;

    iget-object v2, v2, Lcom/androidemu/n64/e;->c:[J

    invoke-virtual {v0, v1, v2}, Lcom/androidemu/n64/Emulator;->addCheat(Ljava/lang/String;[J)V

    return-void
.end method
