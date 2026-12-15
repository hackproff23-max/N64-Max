.class Lcom/androidemu/n64/input/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/KeyProfilesActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/KeyProfilesActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/g;->a:Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    check-cast p1, Landroid/app/Dialog;

    const v0, 0x7f080011

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    iget-object v1, p0, Lcom/androidemu/n64/input/g;->a:Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-static {v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(Lcom/androidemu/n64/input/KeyProfilesActivity;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a()I

    move-result v2

    aput-object v0, v1, v2

    invoke-static {}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/androidemu/n64/input/g;->a:Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-static {}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a()I

    move-result v1

    invoke-static {v0, v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a(Lcom/androidemu/n64/input/KeyProfilesActivity;I)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget-object v0, p0, Lcom/androidemu/n64/input/g;->a:Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-static {}, Lcom/androidemu/n64/input/KeyProfilesActivity;->a()I

    move-result v1

    invoke-static {v0, v1}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b(Lcom/androidemu/n64/input/KeyProfilesActivity;I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/androidemu/n64/input/g;->a:Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-static {v0}, Lcom/androidemu/n64/input/KeyProfilesActivity;->b(Lcom/androidemu/n64/input/KeyProfilesActivity;)V

    goto :goto_0
.end method
