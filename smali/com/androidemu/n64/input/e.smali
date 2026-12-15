.class Lcom/androidemu/n64/input/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/KeyMappingSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/KeyMappingSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/e;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/e;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    const-class v2, Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "key-values"

    iget-object v2, p0, Lcom/androidemu/n64/input/e;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    invoke-static {v2}, Lcom/androidemu/n64/input/KeyMappingSettings;->a(Lcom/androidemu/n64/input/KeyMappingSettings;)[I

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/e;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    invoke-virtual {v1, v0}, Lcom/androidemu/n64/input/KeyMappingSettings;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x0

    return v0
.end method
