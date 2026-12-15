.class public Lcom/androidemu/n64/input/vkeypad/c;
.super Lcom/androidemu/n64/input/vkeypad/Control;


# instance fields
.field private d:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/androidemu/n64/input/vkeypad/Control;-><init>()V

    iput p1, p0, Lcom/androidemu/n64/input/vkeypad/c;->d:I

    return-void
.end method


# virtual methods
.method protected a(FFF)I
    .locals 1

    iget v0, p0, Lcom/androidemu/n64/input/vkeypad/c;->d:I

    return v0
.end method
