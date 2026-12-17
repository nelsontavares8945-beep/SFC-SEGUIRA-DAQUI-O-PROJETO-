.class final Lbr/com/sfc26/basenativa/MainActivity$Navigation;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/sfc26/basenativa/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Navigation"
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/sfc26/basenativa/MainActivity;


# direct methods
.method private constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lbr/com/sfc26/basenativa/MainActivity;Lbr/com/sfc26/basenativa/MainActivity$1;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lbr/com/sfc26/basenativa/MainActivity$Navigation;-><init>(Lbr/com/sfc26/basenativa/MainActivity;)V

    return-void
.end method


# virtual methods
.method public isLocked()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 98
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$600(Lbr/com/sfc26/basenativa/MainActivity;)Z

    move-result v0

    return v0
.end method

.method synthetic lambda$setEditing$1$br-com-sfc26-basenativa-MainActivity$Navigation()V
    .locals 1

    .line 100
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$800(Lbr/com/sfc26/basenativa/MainActivity;)V

    return-void
.end method

.method synthetic lambda$setLocked$0$br-com-sfc26-basenativa-MainActivity$Navigation()V
    .locals 1

    .line 99
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0}, Lbr/com/sfc26/basenativa/MainActivity;->access$800(Lbr/com/sfc26/basenativa/MainActivity;)V

    return-void
.end method

.method public setEditing(Z)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 100
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->access$702(Lbr/com/sfc26/basenativa/MainActivity;Z)Z

    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$Navigation$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lbr/com/sfc26/basenativa/MainActivity$Navigation$$ExternalSyntheticLambda0;-><init>(Lbr/com/sfc26/basenativa/MainActivity$Navigation;)V

    invoke-virtual {p1, v0}, Lbr/com/sfc26/basenativa/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setLocked(Z)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 99
    iget-object v0, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    invoke-static {v0, p1}, Lbr/com/sfc26/basenativa/MainActivity;->access$602(Lbr/com/sfc26/basenativa/MainActivity;Z)Z

    iget-object p1, p0, Lbr/com/sfc26/basenativa/MainActivity$Navigation;->this$0:Lbr/com/sfc26/basenativa/MainActivity;

    new-instance v0, Lbr/com/sfc26/basenativa/MainActivity$Navigation$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lbr/com/sfc26/basenativa/MainActivity$Navigation$$ExternalSyntheticLambda1;-><init>(Lbr/com/sfc26/basenativa/MainActivity$Navigation;)V

    invoke-virtual {p1, v0}, Lbr/com/sfc26/basenativa/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
