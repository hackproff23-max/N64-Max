.class Lcom/androidemu/n64/input/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/h;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/h;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/j;->a:Lcom/androidemu/n64/input/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    const-string v0, "enableController_"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "km_"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "kb"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5f

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/androidemu/n64/input/j;->a:Lcom/androidemu/n64/input/h;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/androidemu/n64/input/h;->a(Lcom/androidemu/n64/input/h;Z)V

    :cond_1
    return-void
.end method
