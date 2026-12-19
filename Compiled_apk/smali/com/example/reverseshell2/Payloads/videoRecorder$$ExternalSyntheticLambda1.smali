.class public final synthetic Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/example/reverseshell2/Payloads/videoRecorder;

.field public final synthetic f$1:Ljava/io/OutputStream;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/example/reverseshell2/Payloads/videoRecorder;Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;->f$0:Lcom/example/reverseshell2/Payloads/videoRecorder;

    iput-object p2, p0, Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;->f$1:Ljava/io/OutputStream;

    iput-object p3, p0, Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;->f$0:Lcom/example/reverseshell2/Payloads/videoRecorder;

    iget-object v1, p0, Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;->f$1:Ljava/io/OutputStream;

    iget-object v2, p0, Lcom/example/reverseshell2/Payloads/videoRecorder$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/example/reverseshell2/Payloads/videoRecorder;->$r8$lambda$njQWXJ2fRuiW6GpaDYhiDDDVe5s(Lcom/example/reverseshell2/Payloads/videoRecorder;Ljava/io/OutputStream;Ljava/lang/String;)V

    return-void
.end method
