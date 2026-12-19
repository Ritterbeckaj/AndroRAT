.class public final synthetic Lcom/example/reverseshell2/jobScheduler$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/example/reverseshell2/jobScheduler;

.field public final synthetic f$1:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lcom/example/reverseshell2/jobScheduler;Landroid/app/job/JobParameters;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/reverseshell2/jobScheduler$$ExternalSyntheticLambda0;->f$0:Lcom/example/reverseshell2/jobScheduler;

    iput-object p2, p0, Lcom/example/reverseshell2/jobScheduler$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/example/reverseshell2/jobScheduler$$ExternalSyntheticLambda0;->f$0:Lcom/example/reverseshell2/jobScheduler;

    iget-object v1, p0, Lcom/example/reverseshell2/jobScheduler$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    invoke-static {v0, v1}, Lcom/example/reverseshell2/jobScheduler;->$r8$lambda$NK3AQywPZWT-22nf7By5zkshxkM(Lcom/example/reverseshell2/jobScheduler;Landroid/app/job/JobParameters;)V

    return-void
.end method
