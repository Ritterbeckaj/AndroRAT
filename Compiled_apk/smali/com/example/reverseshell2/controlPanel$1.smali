.class Lcom/example/reverseshell2/controlPanel$1;
.super Ljava/lang/Object;
.source "controlPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/reverseshell2/controlPanel;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/reverseshell2/controlPanel;


# direct methods
.method constructor <init>(Lcom/example/reverseshell2/controlPanel;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/example/reverseshell2/controlPanel$1;->this$0:Lcom/example/reverseshell2/controlPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 25
    iget-object p1, p0, Lcom/example/reverseshell2/controlPanel$1;->this$0:Lcom/example/reverseshell2/controlPanel;

    invoke-virtual {p1}, Lcom/example/reverseshell2/controlPanel;->finish()V

    .line 26
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.DELETE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/example/reverseshell2/controlPanel$1;->this$0:Lcom/example/reverseshell2/controlPanel;

    invoke-virtual {v1}, Lcom/example/reverseshell2/controlPanel;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 28
    const-string v0, "android.intent.extra.RETURN_RESULT"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 29
    iget-object v0, p0, Lcom/example/reverseshell2/controlPanel$1;->this$0:Lcom/example/reverseshell2/controlPanel;

    invoke-virtual {v0, p1, v1}, Lcom/example/reverseshell2/controlPanel;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
