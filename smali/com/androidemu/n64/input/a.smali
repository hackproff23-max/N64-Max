.class public abstract Lcom/androidemu/n64/input/a;
.super Ljava/lang/Object;


# instance fields
.field protected a:Landroid/content/Context;

.field protected b:Lcom/androidemu/n64/input/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/androidemu/n64/input/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/androidemu/n64/input/a;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/androidemu/n64/input/a;->b:Lcom/androidemu/n64/input/b;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public a(I)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public abstract b(I)I
.end method

.method public b()V
    .locals 0

    return-void
.end method
