.class Lcom/androidemu/n64/q;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/MainActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/q;->a:Lcom/androidemu/n64/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    check-cast p1, Landroid/app/Dialog;

    const v0, 0x7f080011

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.extra.shortcut.INTENT"

    invoke-static {}, Lcom/androidemu/n64/MainActivity;->c()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/q;->a:Lcom/androidemu/n64/MainActivity;

    const v2, 0x7f020003

    invoke-static {v0, v2}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v0

    const-string v2, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/androidemu/n64/q;->a:Lcom/androidemu/n64/MainActivity;

    const/4 v2, -0x1

    invoke-virtual {v0, v2, v1}, Lcom/androidemu/n64/MainActivity;->setResult(ILandroid/content/Intent;)V

    iget-object v0, p0, Lcom/androidemu/n64/q;->a:Lcom/androidemu/n64/MainActivity;

    invoke-virtual {v0}, Lcom/androidemu/n64/MainActivity;->finish()V

    return-void
.end method
