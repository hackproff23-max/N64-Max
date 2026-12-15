.class Lcom/androidemu/n64/input/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/input/KeyMappingSettings;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/input/KeyMappingSettings;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/input/d;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 3

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/androidemu/n64/input/d;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    const-class v2, Lcom/androidemu/n64/input/KeyProfilesActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/androidemu/n64/input/d;->a:Lcom/androidemu/n64/input/KeyMappingSettings;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/androidemu/n64/input/KeyMappingSettings;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 v0, 0x0

    return v0
.end method
