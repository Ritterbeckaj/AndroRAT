.class public Lcom/example/reverseshell2/controlPanel;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "controlPanel.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 16
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    sget p1, Lcom/example/reverseshell2/R$layout;->activity_control_panel:I

    invoke-virtual {p0, p1}, Lcom/example/reverseshell2/controlPanel;->setContentView(I)V

    .line 20
    new-instance p1, Lcom/example/reverseshell2/functions;

    invoke-virtual {p0}, Lcom/example/reverseshell2/controlPanel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/example/reverseshell2/functions;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/example/reverseshell2/controlPanel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/example/reverseshell2/functions;->jobScheduler(Landroid/content/Context;)V

    .line 22
    sget p1, Lcom/example/reverseshell2/R$id;->uninstall:I

    invoke-virtual {p0, p1}, Lcom/example/reverseshell2/controlPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/reverseshell2/controlPanel$1;

    invoke-direct {v0, p0}, Lcom/example/reverseshell2/controlPanel$1;-><init>(Lcom/example/reverseshell2/controlPanel;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    sget p1, Lcom/example/reverseshell2/R$id;->restart:I

    invoke-virtual {p0, p1}, Lcom/example/reverseshell2/controlPanel;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/example/reverseshell2/controlPanel$2;

    invoke-direct {v0, p0}, Lcom/example/reverseshell2/controlPanel$2;-><init>(Lcom/example/reverseshell2/controlPanel;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
