.class Lcom/androidemu/n64/p;
.super Landroid/webkit/WebChromeClient;


# instance fields
.field final synthetic a:Lcom/androidemu/n64/HelpActivity;


# direct methods
.method constructor <init>(Lcom/androidemu/n64/HelpActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/androidemu/n64/p;->a:Lcom/androidemu/n64/HelpActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/androidemu/n64/p;->a:Lcom/androidemu/n64/HelpActivity;

    invoke-virtual {v0, p2}, Lcom/androidemu/n64/HelpActivity;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
