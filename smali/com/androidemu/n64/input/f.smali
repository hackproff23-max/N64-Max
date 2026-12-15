.class Lcom/androidemu/n64/input/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/KeyPreference;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/KeyPreference;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/f;->a:Lcom/androidemu/n64/input/KeyPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 1

    invoke-static {p2}, Lcom/androidemu/n64/input/KeyPreference;->c(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/f;->a:Lcom/androidemu/n64/input/KeyPreference;

    invoke-virtual {v0, p2}, Lcom/androidemu/n64/input/KeyPreference;->b(I)V

    const/4 v0, 0x1

    goto :goto_0
.end method
